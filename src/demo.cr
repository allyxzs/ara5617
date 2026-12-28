# Command-line demo for ARA 5617 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5617"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5617.summary(lang)
puts Ara5617.privacy_note(lang)
puts
puts "== Ideas =="
Ara5617::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5617.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5617.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5617.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5617::Task.new("venue", true), Ara5617::Task.new("cake")]
guests = [Ara5617::Guest.new("Ana", 1, true), Ara5617::Guest.new("Bob", 1)]
moments = [Ara5617::Moment.new("19:00", "arrival"), Ara5617::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5617.tasks_done(tasks)}/#{tasks.size} (#{Ara5617.progress(Ara5617.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5617.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5617.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5617.budget_share(195.5, guests.size)}"
puts Ara5617.retrospective(moments, lang)
puts Ara5617.welcome("Allyson", lang)
