# Command-line demo for ARA 4111 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4111"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4111.summary(lang)
puts Ara4111.privacy_note(lang)
puts
puts "== Ideas =="
Ara4111::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4111.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4111.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4111.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4111::Task.new("venue", true), Ara4111::Task.new("cake")]
guests = [Ara4111::Guest.new("Ana", 1, true), Ara4111::Guest.new("Bob", 1)]
moments = [Ara4111::Moment.new("19:00", "arrival"), Ara4111::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4111.tasks_done(tasks)}/#{tasks.size} (#{Ara4111.progress(Ara4111.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4111.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4111.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4111.budget_share(195.5, guests.size)}"
puts Ara4111.retrospective(moments, lang)
puts Ara4111.welcome("Allyson", lang)
