# Command-line demo for ARA 5496 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5496"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5496.summary(lang)
puts Ara5496.privacy_note(lang)
puts
puts "== Ideas =="
Ara5496::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5496.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5496.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5496.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5496::Task.new("venue", true), Ara5496::Task.new("cake")]
guests = [Ara5496::Guest.new("Ana", 1, true), Ara5496::Guest.new("Bob", 1)]
moments = [Ara5496::Moment.new("19:00", "arrival"), Ara5496::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5496.tasks_done(tasks)}/#{tasks.size} (#{Ara5496.progress(Ara5496.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5496.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5496.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5496.budget_share(195.5, guests.size)}"
puts Ara5496.retrospective(moments, lang)
puts Ara5496.welcome("Allyson", lang)
