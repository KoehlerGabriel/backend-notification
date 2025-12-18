module Types
  class ApplicationChannelType < Types::BaseObject
    field :id, ID, null: false
    field :channel, String, null: false
    field :enabled, Boolean, null: false

    def channel
      # Garante que sempre retorne uma string válida
      # O enum pode retornar símbolo ou string, então convertemos para string
      channel_value = object.read_attribute(:channel) || object.channel
      channel_value.to_s
    end
  end
end
