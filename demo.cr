# Command-line demo for ARA 4339 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4339"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4339.summary(lang)
puts Ara4339.privacy_note(lang)
puts
puts "== Ideas =="
Ara4339::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4339.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4339.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4339.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4339::Task.new("venue", true), Ara4339::Task.new("cake")]
guests = [Ara4339::Guest.new("Ana", 1, true), Ara4339::Guest.new("Bob", 1)]
moments = [Ara4339::Moment.new("19:00", "arrival"), Ara4339::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4339.tasks_done(tasks)}/#{tasks.size} (#{Ara4339.progress(Ara4339.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4339.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4339.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4339.budget_share(195.5, guests.size)}"
puts Ara4339.retrospective(moments, lang)
puts Ara4339.welcome("Allyson", lang)
