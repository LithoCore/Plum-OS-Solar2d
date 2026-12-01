local M = {}

M.current = "en"
M.strings = {
  ru = {
    welcome_desc = "Добро пожаловать в PlumOS!\n\nВстречайте версию %s, в скором времени дизайн будет дорабатываться и обновляться.\n\nByteQuake",
    next_btn = "Продолжить",
    accept_btn = "Принимаю",
    back_btn = "Назад",
    privacy_title_1 = "Конфиденциальность",
    privacy_title_2 = "в PlumOS",
    privacy_desc = "Мы уважаем ваше личное пространство и создаём систему, в которой данные принадлежат только вам. PlumOS работает полностью локально на вашем устройстве и не отправляет личные файлы, переписки, историю действий или пароли на сторонние серверы.\n\nЧто сохраняется локально:\n• Персональные настройки, темы оформления и выбранный язык\n• Расположение иконок, виджетов и элементов рабочего стола\n• Данные и прогресс встроенных системных приложений\n\nПолный контроль:\nСистема не использует скрытую телеметрию и рекламные трекеры. Вы в любой момент можете просмотреть, сбросить или полностью очистить все локальные данные PlumOS в разделе «Настройки»."
  },

  en = {
    welcome_desc = "Welcome to PlumOS!\n\nMeet version %s, the design will be refined and updated soon.\n\nByteQuake",
    next_btn = "Continue",
    accept_btn = "Accept",
    back_btn = "Back",
    privacy_title_1 = "Privacy",
    privacy_title_2 = "in PlumOS",
    privacy_desc = "We respect your personal space and build a system where your data belongs strictly to you. PlumOS runs entirely locally on your device and never transmits your personal files, messages, activity history, or passwords to external servers.\n\nWhat is stored locally:\n• Personal preferences, color themes, and system language\n• Home screen layout, icons, and widget placements\n• Data and progress from built-in system apps\n\nFull control:\nPlumOS uses zero hidden telemetry or ad trackers. You can inspect, reset, or completely wipe all local system data at any time through Settings."
  }
}
function M.get(key)
  return M.strings[M.current][key] or key
end
return M