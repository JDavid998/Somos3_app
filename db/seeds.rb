puts "Limpiando base de datos..."
Leadlog.destroy_all
Booking.destroy_all
Customer.destroy_all
Lead.destroy_all
Building.destroy_all
User.destroy_all

puts "\n Creando usuarios..."
# Usuario Admin
admin = User.create!(
  email: 'admin@somos.com',
  password: '4dm1v50m05',
  password_confirmation: '4dm1v50m05',
  admin: true,
  first_name: 'Admin',
  last_name: 'Somos'
)
puts "✓ Admin creado: #{admin.email} (password: 4dm1v50m05)"

puts "\nCreando edificios..."
# Edificios con servicio disponible
building1 = Building.create!(
  name: 'Multifamiliares Meta',
  address: 'CL 52 B S 24 45',
  city: 'BOGOTA',
  state: 'CUNDINAMARCA',
  available: true
)

building2 = Building.create!(
  name: 'Multifamiliares Nariño',
  address: 'CL 52 F S 24 50 ',
  city: 'BOGOTA',
  state: 'CUNDINAMARCA',
  available: true
)

building3 = Building.create!(
  name: 'Multifamiliar Cundinamarca',
  address: 'CL 47B S 23B 70',
  city: 'BOGOTA',
  state: 'CUNDINAMARCA',
  available: true
)
puts " Edificios con servicio disponible creados."

# Edificios sin servicio disponible
building4 = Building.create!(
  name: 'Multifamiliar Antioquia',
  address: 'TV 23 41 S 47 A',
  city: 'BOGOTA',
  state: 'CUNDINAMARCA',
  available: false
)
building5 = Building.create!(
  name: 'Multifamiliar Chocó',
  address: 'KR 24 S 47A 61',
  city: 'BOGOTA',
  state: 'CUNDINAMARCA',
  available: false
)
puts " Edificios sin servicio disponible creados."
puts "\nCreando leads..."
lead1 = Lead.create!(
  building: building1,
  first_name: 'Juan jose',
  last_name: 'Pérez rodriguez',
  email: 'juan.perez@email.com',
  phone: '+573213456789',
  interested_plan: 'essential',
  stage: :new
)
lead2 = Lead.create!(
  building: building2,
  first_name: 'María ximena',
  last_name: 'londoño',
  email: 'maria.ximena@email.com',
  phone: '+573213456789',
  interested_plan: 'pro',
  stage: :new
)
lead3 = Lead.create!(
  building: building3,
  first_name: 'Carlos',
  last_name: 'Aristizabal',
  email: 'carlos.lopez@email.com',
  phone: '+573213456789',
  interested_plan: 'enterprise',
  stage: :not_viable
)

lead4 = Lead.create!(
  building: building4,
  first_name: 'Analia',
  last_name: 'Muñoz',
  email: 'ana.munoz@email.com',
  phone: '+573213456789',
  interested_plan: 'essential',
  stage: :not_viable
)
lead5 = Lead.create!(
  building: building5,
  first_name: 'Lucas',
  last_name: 'Rojas',
  email: 'lucas.rojas@email.com',
  phone: '+573213456789',
  interested_plan: 'pro',
  stage: :not_viable
)

lead6 = Lead.create!(
  building: building1,
  first_name: 'Sofia',
  last_name: 'Torres Alvarez',
  email: 'sofia.torres@email.com',
  phone: '+573213456789',
  interested_plan: 'essential',
  stage: :scheduled
)
lead7 = Lead.create!(
  building: building2,
  first_name: 'Ronald Eduardo',
  last_name: 'Gomez',
  email: 'ronald.gomez@email.com',
  phone: '+573213456789',
  interested_plan: 'pro',
  stage: :scheduled
)
lead8 = Lead.create!(
  building: building3,
  first_name: 'Luz Elena',
  last_name: 'Arias Martinez',
  email: 'luz.arias@email.com',
  phone: '+573213456789',
  interested_plan: 'enterprise',
  stage: :scheduled
)

lead9 = Lead.create!(
  building: building1,
  first_name: 'Miguel Angel',
  last_name: 'Quiroga',
  email: 'miguel.quiroga@email.com',
  phone: '+573213456789',
  interested_plan: 'essential',
  stage: :not_interested
)
lead10 = Lead.create!(
  building: building2,
  first_name: 'Valentina',
  last_name: 'Cruz',
  email: 'valentina.cruz@email.com',
  phone: '+573213456789',
  interested_plan: 'pro',
  stage: :not_interested
)


lead11 = Lead.create!(
  building: building1,
  first_name: 'Diego Fernando',
  last_name: 'Gonzalez',
  email: 'diego.gonzalez@email.com',
  phone: '+573213456789',
  interested_plan: 'essential',
  stage: :customer
)
lead12 = Lead.create!(
  building: building2,
  first_name: 'Andrea',
  last_name: 'Ramirez',
  email: 'andrea.ramirez@email.com',
  phone: '+573213456789',
  interested_plan: 'pro',
  stage: :customer
)
lead13 = Lead.create!(
  building: building3,
  first_name: 'Sebastian',
  last_name: 'Vargas Otalora',
  email: 'sebastian.vargas@email.com',
  phone: '+573213456789',
  interested_plan: 'enterprise',
  stage: :customer
)


puts " Leads creados."
puts "\nCreando booking de leads programados..."
 Booking.create!(
  lead: lead6,
  scheduled_date: Date.today + 3.days,
  scheduled_time: Time.parse('10:00'),
  status: 'pending',
  notes: 'Instalación en la mañana',
)
  Booking.create!(
  lead: lead7,
  scheduled_date: Date.today + 5.days,
  scheduled_time: Time.parse('14:00'),
  status: 'confirmed',
  notes: 'Instalación en la tarde',
)
  Booking.create!(
  lead: lead8,
  scheduled_date: Date.today + 7.days,
  scheduled_time: Time.parse('16:00'),
  status: 'pending',
  notes: 'Instalación empresarial',
)

puts " Booking creados."

puts "creando customers..."
Customer.create!(
  lead: lead11,
  plan: lead11.interested_plan,
  monthly_fee: 50.000,
  start_date: Date.today - 30.days,
  status: :active
)
Customer.create!(
  lead: lead12,
  plan: lead12.interested_plan,
  monthly_fee: 70.000,
  start_date: Date.today - 20.days,
  status: :active
)
Customer.create!(
  lead: lead13,
  plan: lead13.interested_plan,
  monthly_fee: 100.000,
  start_date: Date.today - 15.days,
  status: :active
)

puts " Customers creados."
puts "creando leadlogs..."
Leadlog.create!(
  lead: lead1,
  user: admin,
  content: 'Lead interesado en el plan basico. Llamar mañana para seguimiento.',
  log_type: 'note'
)
Leadlog.create!(
  lead: lead1,
  user: admin,
  content: 'Llamada realizada. El lead preguantó por precios y cobertura.',
  log_type: 'call'
)
Leadlog.create!(
  lead: lead6,
  user: admin,
  content: 'Instalación programada para el 2024-05-10 a las 10:00 AM.',
  log_type: 'system'

)
Leadlog.create!(
  lead: lead6,
  user: admin,
  content: 'email de confirmación con detalles de la instalación enviado al lead.',
  log_type: 'system'

)
Leadlog.create!(
  lead: lead4,
  user: admin,
  content: 'Lead no viable. Edificio sin cobertura.',
  log_type: 'status_change'
)
Leadlog.create!(
  lead: lead11,
  user: admin,
  content: 'Lead convertido a cliente. Plan basico activado.',
  log_type: 'system'
)
Leadlog.create!(
  lead: lead2,
  user: admin,
  content: 'Email enviado con información del plan premium y beneficios.',
  log_type: 'email'
)
Leadlog.create!(
  lead: lead3,
  user: admin,
  content: 'Reunión virtual realizada. Lead no viable ',
  log_type: 'meeting'
)
Leadlog.create!(
  lead: lead3,
  user: admin,
  content: 'Lead no viable. Edificio sin cobertura.',
  log_type: 'status_change'
)

Leadlog.create!(
  lead: lead5,
  user: admin,
  content: 'Lead no viable. Edificio sin cobertura.',
  log_type: 'status_change'
)
puts " Leadlogs creados."

puts "SEEDS COMPLETADOS EXITOSAMENTE!"
puts "="*50
puts "\n Resumen de datos creados:"
puts "   #{User.count} usuarios (admin@somos.com - password: 4dm1n50m05)"
puts "    #{Building.count} edificios (#{Building.where(available: true).count} disponibles)"
puts "    #{Lead.count} leads:"
puts "     #{Lead.stage_new.count} nuevos"
puts "     #{Lead.stage_not_viable.count} no viables"
puts "     #{Lead.stage_scheduled.count} programados"
puts "     #{Lead.stage_not_interested.count} no interesados"
puts "     #{Lead.stage_customer.count} clientes"
puts "    #{Booking.count} bookings programados"
puts "    #{Customer.count} clientes activos"
puts "    #{Leadlog.count} notas de seguimiento"
puts "\n¡Listo para probar la aplicación!"
puts "   Inicia sesión con: admin@somos.com / password: 4dm1n50m05"
puts "="*50
