class BankrollEntryService
  def self.create_or_update_with_prize(bankroll_entry, params)
    new(bankroll_entry, params).create_or_update_with_prize
  end

  def initialize(bankroll_entry, params)
    @bankroll_entry = bankroll_entry
    @params = params
    @prize_won = params[:prize_won].to_f
  end

  def create_or_update_with_prize
    result = { success: false, entries: [], errors: [] }

    ActiveRecord::Base.transaction do
      # 1. Salvar/atualizar a entrada principal
      if @bankroll_entry.update(@params.except(:prize_won))
        result[:entries] << @bankroll_entry
        result[:success] = true

        # 2. Gerenciar entrada de prêmio se necessário
        handle_prize_entry(result)
      else
        result[:errors] = @bankroll_entry.errors.full_messages
        raise ActiveRecord::Rollback
      end
    end

    result
  end

  private

  def handle_prize_entry(result)
    existing_prize_entry = find_existing_prize_entry

    if @prize_won > 0
      if existing_prize_entry
        # Atualizar entrada de prêmio existente
        update_prize_entry(existing_prize_entry, result)
      else
        # Criar nova entrada de prêmio APENAS se não existe
        create_new_prize_entry(result)
      end
    elsif existing_prize_entry
      # Remover entrada de prêmio se prize_won foi zerado
      existing_prize_entry.destroy!
      result[:entries] << { destroyed: existing_prize_entry }
    end
  end

  def find_existing_prize_entry
    return nil unless @bankroll_entry.tournament_id

    # Buscar entrada de prêmio existente para o mesmo torneio e usuário
    # Usar uma busca mais ampla para evitar duplicatas
    @bankroll_entry.user.bankroll_entries
                   .where(
                     entry_type: 'tournament_prize',
                     tournament_id: @bankroll_entry.tournament_id
                   )
                   .where.not(id: @bankroll_entry.id)
                   .first
  end

  def update_prize_entry(prize_entry, result)
    prize_params = build_prize_params
    
    if prize_entry.update(prize_params.merge(amount: @prize_won))
      result[:entries] << prize_entry
    else
      result[:errors] += prize_entry.errors.full_messages
      raise ActiveRecord::Rollback
    end
  end

  def create_new_prize_entry(result)
    # Verificação adicional antes de criar
    existing_check = @bankroll_entry.user.bankroll_entries
                                    .where(
                                      entry_type: 'tournament_prize',
                                      tournament_id: @bankroll_entry.tournament_id
                                    )
                                    .where.not(id: @bankroll_entry.id)
                                    .exists?

    if existing_check
      # Se já existe, buscar e atualizar
      existing_entry = find_existing_prize_entry
      if existing_entry
        update_prize_entry(existing_entry, result)
        return
      end
    end

    # Criar nova entrada apenas se não existe
    prize_entry = @bankroll_entry.user.bankroll_entries.build(
      build_prize_params.merge(
        entry_type: 'tournament_prize',
        amount: @prize_won
      )
    )

    if prize_entry.save
      result[:entries] << prize_entry
    else
      result[:errors] += prize_entry.errors.full_messages
      raise ActiveRecord::Rollback
    end
  end

  def build_prize_params
    {
      bankroll: @bankroll_entry.bankroll,
      tournament_id: @bankroll_entry.tournament_id,
      entry_date: @bankroll_entry.entry_date,
      description: "Prêmio - #{@bankroll_entry.tournament&.name || 'Torneio'}",
      notes: generate_prize_notes,
      position: @bankroll_entry.position,
      players_count: @bankroll_entry.players_count,
      prize_won: @prize_won
    }
  end

  def generate_prize_notes
    base_note = "Prêmio automático"
    
    if @bankroll_entry.tournament
      base_note += " do torneio: #{@bankroll_entry.tournament.name}"
    end
    
    if @bankroll_entry.position
      base_note += " (#{@bankroll_entry.position}º lugar)"
    end
    
    base_note
  end
end
