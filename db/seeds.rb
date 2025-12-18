# frozen_string_literal: true

puts "Criando seed de dados..."

app = Application.find_or_create_by!(name: "Vibbra Demo App")
puts "✓ Application criada: #{app.name}"

email_config = EmailConfiguration.find_or_create_by!(application: app) do |config|
  config.smtp_host = "smtp.gmail.com"
  config.smtp_port = 587
  config.smtp_login = "demo@vibbra.com"
  config.smtp_password = "senha_demo_123"
  config.sender_email = "noreply@vibbra.com"
end
puts "EmailConfiguration criada"

SmsConfiguration.find_or_create_by!(application: app) do |config|
  config.provider = "twillio"
  config.login = "fake-login-for-demo"
  config.password = "fake-password-for-demo"
end

puts "SmsConfiguration criada"

WebPushConfiguration.find_or_create_by!(application: app) do |config|
  config.site_name = "Vibbra Demo App"
  config.site_url = "https://vibbra.com"
  config.permission_message = "We use cookies to ensure you get the best experience on our website."
  config.allow_button_text = "Allow"
  config.deny_button_text = "Deny"
  config.welcome_title = "Welcome to Vibbra!"
  config.welcome_message = "We're happy to have you on board. Your account has been created successfully!"
  config.welcome_link_enabled = true
  config.welcome_link_url = "https://vibbra.com/welcome"
end
puts "✓ WebPushConfiguration criada"

template_welcome = EmailTemplate.find_or_create_by!(application: app, name: "Boas-vindas") do |t|
  t.content = <<~HTML
    <!DOCTYPE html>
    <html>
    <head>
      <style>
        body { font-family: Arial, sans-serif; background: #f4f4f4; padding: 20px; }
        .container { background: #fff; padding: 30px; border-radius: 8px; max-width: 600px; margin: 0 auto; }
        .header { color: #333; border-bottom: 2px solid #007bff; padding-bottom: 10px; }
        .content { margin: 20px 0; color: #555; }
        .button { background: #007bff; color: #fff; padding: 12px 24px; text-decoration: none; border-radius: 5px; display: inline-block; }
      </style>
    </head>
    <body>
      <div class="container">
        <h1 class="header">Bem-vindo à Vibbra!</h1>
        <div class="content">
          <p>Olá {{nome}},</p>
          <p>Estamos muito felizes em ter você conosco. Sua conta foi criada com sucesso!</p>
          <p>Clique no botão abaixo para começar:</p>
          <a href="{{link_ativacao}}" class="button">Ativar Conta</a>
        </div>
      </div>
    </body>
    </html>
  HTML
end

puts "Template criado"

recovery_template = EmailTemplate.find_or_create_by!(application: app, name: "Recuperação de Senha") do |t|
  t.content = <<~HTML
    <!DOCTYPE html>
    <html>
    <head>
      <style>
        body { font-family: Arial, sans-serif; background: #f4f4f4; padding: 20px; }
        .container { background: #fff; padding: 30px; border-radius: 8px; max-width: 600px; margin: 0 auto; }
        .header { color: #e74c3c; border-bottom: 2px solid #e74c3c; padding-bottom: 10px; }
        .content { margin: 20px 0; color: #555; }
        .code { background: #f8f9fa; padding: 15px; font-size: 24px; font-weight: bold; text-align: center; letter-spacing: 5px; border-radius: 5px; }
      </style>
    </head>
    <body>
      <div class="container">
        <h1 class="header">Recuperação de Senha</h1>
        <div class="content">
          <p>Olá {{nome}},</p>
          <p>Recebemos uma solicitação para redefinir sua senha. Use o código abaixo:</p>
          <div class="code">{{codigo}}</div>
          <p>Este código expira em 15 minutos.</p>
          <p>Se você não solicitou essa alteração, ignore este email.</p>
        </div>
      </div>
    </body>
    </html>
  HTML
end

puts "Template criado"

notifications_data = [
  {
    channel: :email,
    origin: :platform,
    message: "Seja bem-vindo à nossa plataforma!",
    email_template: template_boas_vindas,
    histories: [
      { recipient: "joao@email.com", status: :sent },
      { recipient: "maria@email.com", status: :read },
      { recipient: "pedro@email.com", status: :failed }
    ]
  },
  {
    channel: :email,
    origin: :api,
    message: "Sua senha foi alterada com sucesso.",
    email_template: template_recuperacao,
    histories: [
      { recipient: "ana@email.com", status: :sent },
      { recipient: "carlos@email.com", status: :received }
    ]
  },
  {
    channel: :web_push,
    origin: :platform,
    title: "Nova promoção!",
    message: "Aproveite 50% de desconto em todos os planos!",
    histories: [
      { recipient: "user_token_abc123", status: :sent },
      { recipient: "user_token_def456", status: :read },
      { recipient: "user_token_ghi789", status: :pending }
    ]
  },
  {
    channel: :sms,
    origin: :api,
    message: "Seu código de verificação é: 123456",
    histories: [
      { recipient: "+5511988887777", status: :sent },
      { recipient: "+5511966665555", status: :failed }
    ]
  },
  {
    channel: :web_push,
    origin: :api,
    title: "Lembrete",
    message: "Você tem uma reunião em 15 minutos.",
    histories: [
      { recipient: "user_token_jkl012", status: :received }
    ]
  }
]

notifications_data.each do |data|
  histories = data.delete(:histories)

  notification = Notification.find_or_create_by!(
    application: app,
    channel: data[:channel],
    origin: data[:origin],
    message: data[:message]
  ) do |n|
    n.title = data[:title]
    n.email_template = data[:email_template]
  end

  histories.each do |history_data|
    NotificationHistory.find_or_create_by!(
      notification: notification,
      recipient: history_data[:recipient]
    ) do |h|
      h.status = history_data[:status]
    end
  end

  puts "Notificação #{data[:channel]} criada com #{histories.size} históricos"
end

puts "\n Seed concluída com sucesso!"