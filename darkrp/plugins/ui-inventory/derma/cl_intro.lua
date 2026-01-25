local waveSegments = 32
local helixSegments = 76
local helixHeight = 64
local material = Material("materials/documents/hp.png")

local e1 = Material("interval_ui/intro/image18.png")
local e2 = Material("interval_ui/intro/image6.jpg")
local e3 = Material("interval_ui/intro/image22.png")
local e4 = Material("interval_ui/intro/image20.png")
local e5 = Material("interval_ui/intro/image5.jpg")
local e6 = Material("interval_ui/intro/image1.jpg")
local e7 = Material("interval_ui/intro/image3.jpg")
local e8 = Material("interval_ui/intro/image7.jpg")
local e9 = Material("interval_ui/intro/image17.jpg")
local e10 = Material("interval_ui/intro/image10.jpg")
local e11 = Material("interval_ui/intro/image8.jpg")
local e12 = Material("interval_ui/intro/image9.jpg")
local e13 = Material("interval_ui/intro/image4.jpg")
local e14 = Material("interval_ui/intro/image21.jpg")
local e15 = Material("interval_ui/intro/image15.jpg")
local e16 = Material("interval_ui/intro/image14.jpg")
local e17 = Material("interval_ui/intro/image19.jpg")
local e18 = Material("interval_ui/intro/image12.jpg")
local e19 = Material("interval_ui/intro/image2.jpg")
local e20 = Material("interval_ui/intro/image11.jpg")
local e21 = Material("interval_ui/intro/image13.jpg")
local e22 = Material("interval_ui/intro/image16.png")


DEFINE_BASECLASS("EditablePanel")

local PANEL = {}

function PANEL:Init()
	if (IsValid(ix.gui.intro)) then
		ix.gui.intro:Remove()
	end

	ix.gui.intro = self

	self:SetSize(ScrW(), ScrH())
	self:SetPos(0, 0)
	self:SetZPos(99999)
	self:MakePopup()
    self:SetCursor("blank") -- remove cursor

	if (IsValid(ix.gui.characterMenu)) then
		if ix.gui.characterMenu.channel then
			ix.gui.characterMenu.channel:SetVolume(0)
		end
	end

	-- animation parameters
	self.introBegin = false
	self.spacetext = 1
    self.StartPlay = false
	self.bBackground = true
	self.volume = 0.6
	self.sunbeamOffset = 0
    self.preslide = 0
	self.slide1 = 0
	self.slide2 = 0
	self.slide3 = 0
	self.slide4 = 0
	self.slide5 = 0
	self.slide6 = 0
	self.slide6extra = 0
	self.slide7 = 0
	self.slide8 = 0
	self.textTwo = 0
    self.toContinue = 0
	self.kickTarget = 0
	self.helix = 0
	self.helixAlpha = 0
	self.continueText = 0
	self.pulse = 0
	self.overAlpha = 0
    self.channels = {}

	self.waves = {
		{1.1, 0},
		{1.1, math.pi},
		{1.1, math.pi * 1.6},
		{1.1, math.pi * 0.5}
	}
end

-- @todo h a c k
-- function PANEL:Think()
-- 	if (IsValid(LocalPlayer())) then
-- 		self:BeginIntro()
-- 		self.Think = nil
-- 	end
-- end

function PANEL:BeginIntro()
    self.beginIntro = true
    self:MoveToFront()
	self:RequestFocus()

    timer.Create("ixIntroStart", 1, 1, function()
        timer.Simple(0.255, function()
            sound.PlayFile("sound/interval_ui/compress.mp3", "", function(channel, status, error)
                if (IsValid(channel)) then
                    channel:SetVolume(self.volume)
                    self.channels[channel] = true
                end
            end)
        end)
    end)
end

function PANEL:AnimateWaves(target, bReverse)
	for i = bReverse and #self.waves or 1,
		bReverse and 1 or #self.waves,
		bReverse and -1 or 1 do

		local animation = self:CreateAnimation(2, {
			index = 20 + (bReverse and (#self.waves - i) or i),
			bAutoFire = false,
			target = {
				waves = {
					[i] = {target}
				}
			},
			easing = bReverse and "inQuart" or "outQuint"
		})

		timer.Simple((bReverse and (#self.waves - i) or i) * 0.1, function()
			if (IsValid(self) and animation) then
				animation:Fire()
			end
		end)

		-- return last animation that plays
		if ((bReverse and i == 1) or (!bReverse and i == #self.waves)) then
			return animation
		end
	end
end

-- Структура для хранения информации о слайде
local function CreateSlide(data)
    local slide = {
        material = data.material,
		title = data.title,
		text = data.text,
        duration = data.duration or 4,
        fadeInDuration = data.fadeInDuration or 4,
        fadeOutDuration = data.fadeOutDuration or 4,
        noLines = data.noLines or false,
        noSpace = data.noSpace or false,
        fadeInEasing = data.fadeInEasing or "inQuad",
        fadeOutEasing = data.fadeOutEasing or "inQuint",
        sounds = data.sounds or {},
        onComplete = data.onComplete
    }
    return slide
end

-- Функция для создания анимации слайда
function PANEL:AnimateSlide(slide, index)
    local varName = "slide" .. index
    self[varName] = 0

    -- Создаем цепочку анимаций
    local animation = self:CreateAnimation(slide.fadeInDuration, {
        target = {[varName] = 1},
        easing = slide.fadeInEasing,
        bIgnoreConfig = true,
        Think = function(animation, panel)
            if not IsValid(self) then return end
            if not self.channels then return end
            
            -- Проигрываем звуки
            if not panel["sound" .. index] then
                panel["sound" .. index] = true
                
                -- Проигрываем все звуки из списка
                for _, soundData in ipairs(slide.sounds) do
                    if soundData.delay then
                        timer.Simple(soundData.delay, function()
                            if not IsValid(self) then return end
                            sound.PlayFile(soundData.path, "", function(chan)
                                if not chan then return end
                                chan:Play()
                                chan:SetVolume(soundData.volume or 1)
                                if soundData.loop then
                                    chan:EnableLooping(true)
                                end
                                self.channels[chan] = true
                            end)
                        end)
                    else
                        sound.PlayFile(soundData.path, "", function(chan)
                            if not chan then return end
                            chan:Play()
                            chan:SetVolume(soundData.volume or 1)
                            if soundData.loop then
                                chan:EnableLooping(true)
                            end
                            self.channels[chan] = true
                        end)
                    end
                end
            end
        end
    })

    -- -- Добавляем анимацию показа
    -- animation:CreateAnimation(slide.duration, {
    --     target = {[varName] = 1},
    --     easing = "linear",
    --     bIgnoreConfig = true
    -- })

    -- Добавляем анимацию исчезновения
	timer.Simple(slide.duration, function()
		if IsValid(self) then
			animation:CreateAnimation(slide.fadeOutDuration, {
				target = {[varName] = 0},
				easing = slide.fadeOutEasing,
				bIgnoreConfig = true
			})
		end
	end)

    return animation
end

-- Функция для отрисовки текста слайда
function PANEL:DrawSlideText(slide, alpha)
    if not slide then return end

    -- Рисуем заголовок
    -- if slide.title then
    --     surface.SetFont("interval_ui.Large")
    --     ix.util.DrawText(slide.title, ScrW() * 0.5, ScrH() * 0.6, Color(218, 208, 197, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "interval_ui.Large")
    -- end

	local boxY = 215

    if not slide.noLines then
		surface.SetDrawColor(58, 58, 58, alpha * 0.2)
        surface.SetMaterial(ix.util.GetMaterial("interval_ui/terminal_tvtv.png"))
        surface.DrawTexturedRect(0, 0, ScrW(), ScrH())
    end

    -- Рисуем основной текст
    if slide.text then
		draw.RoundedBox(0, 0, ScrH() - boxY, ScrW(), boxY, Color(0, 0, 0, 255))
		
		if slide.title then
            ix.util.DrawText(slide.title, 30, ScrH() - boxY + 15, Color(224, 93, 41, alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "interval_ui.Medium")
		end

        surface.SetFont("interval_ui.Medium")
        local wrappedText = ix.util.WrapText(slide.text, ScrW() * 0.98, "interval_ui.Medium")
        local y = ScrH() - boxY + (slide.title and 50 or 15)
        for _, line in ipairs(wrappedText) do
            ix.util.DrawText(line, 30, y, Color(218, 208, 197, alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "interval_ui.Medium")
            y = y + 25
        end
    end

    if not slide.noSpace then
        ix.util.DrawText("ПРОБЕЛ - Пропустить", ScrW() - 15, ScrH() - 30, Color(224, 93, 41, alpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_RIGHT, "interval_ui.Small")
    end
end

function PANEL:StartNextSlide(index)
    self.StartPlay = true
    if not index then index = (self.currentIndex or 1) end
    if not IsValid(self) then return end
    if index > #self.slides then return end

    local slide = self.slides[index]
    local totalDuration = slide.fadeInDuration + slide.duration + slide.fadeOutDuration
    self.currentIndex = index

    self:AnimateSlide(slide, index)

    if timer.Exists("intro_timer") then
        timer.Remove("intro_timer")
    end

    -- Если это последний слайд, добавляем таймер для принудительного закрытия
    if index == #self.slides then
        if timer.Exists("intro_force_close") then
            timer.Remove("intro_force_close")
        end
        
        timer.Create("intro_force_close", 12, 1, function()
            if IsValid(self) then
                print("[INTRO] Принудительное закрытие интро - последний слайд показывался более 20 секунд")
                self:Remove(true)
            end
        end)
    end

    timer.Create("intro_timer", totalDuration, 1, function()
        if IsValid(self) then
            -- Удаляем таймер принудительного закрытия, если интро завершилось нормально
            if timer.Exists("intro_force_close") then
                timer.Remove("intro_force_close")
            end
            
            if (index + 1) <= #self.slides then
                self:StartNextSlide(index + 1)
            else
                self:Remove()
            end
        end
    end)
end

local headphones_bg = ix.util.GetMaterial("interval_ui/intro/headphones_bg.png")

function PANEL:BeginAnimation()
    self.introBegin = true
    self:MoveToFront()
    self:RequestFocus()

    -- Определяем слайды
    self.slides = {
		CreateSlide({
            material = headphones_bg,
            duration = 4,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            noLines = true,
            noSpace = true
        }),
        CreateSlide({
            material = e1,
            duration = 18,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            title = "2004 год",
            text = "Жизнь на Земле стала нестабильной, но оставалась еще относительно привычной. Однако на горизонте начали сгущаться тучи, как в прямом, так и в переносном смысле. Портальные штормы, вызванные разрывом реальности между Землей и миром Зен, постепенно нарастали, порождая хаос.",
            sounds = {
				{
					path = "sound/interval_ui/alarm/workshiftalarm.ogg", -- звук сирены
					volume = 0.2, -- 0.2 громкости
					delay = 1.5 -- 1.5 секунды задержки
				},
				{
					path = "sound/interval_ui/lore/1.mp3", -- запись голоса для лора
					volume = 3, -- 1 громкости
					delay = 0 -- 0 секунд задержки
				},
			}
        }),
        CreateSlide({
            material = e2,
            duration = 18,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "По всей планете возникали зоны аномальной активности, из которых появлялись жуткие существа. Люди были вынуждены покидать небольшие города и деревни, концентрируясь в крупных мегаполисах, где правительство пыталось удерживать порядок. Флора и фауна Земли начала изменяться под воздействием потусторонних сил",
            sounds = {
                {
					path = "sound/interval_ui/ambient/cymbals/amb_cymbal_high_07.mp3",
					volume = 0.2,
					delay = 1
				},
				{
					path = "sound/interval_ui/lore/2.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e3,
            duration = 14,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Страны вступали в конфликты за ресурсы, одновременно борясь с неуправляемыми существами из Зена, что еще больше дестабилизировало обстановку. И правительства всех стран пытались справиться с кризисом, но портальные штормы продолжали усиливаться.",
            sounds = {
                {
					path = "sound/interval_ui/ambient/cymbals/amb_cymbal_high_07.mp3",
					volume = 0.2,
					delay = 1
				},
				{
					path = "sound/interval_ui/lore/3.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e4,
            duration = 18,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            title = "Глава 2: 2005 год",
            text = "Ранним утром в небе Земли появились огромные облака, покрытые странным зеленым сиянием. Над территорией США прогремел мощный взрыв, откуда возникла гигантская конструкция монолитных масштабов — позже её назовут Цитаделью.",
            sounds = {
				{
					path = "sound/interval_ui/lore/4.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e5,
            duration = 16,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Она начала издавать мощные импульсы, что будто бы слышало все население земли. Спустя какие-то минуты над крупными городами, будто бы по команде начали возникать порталы, не похожие на те, что возникали хаотично. Они имели свою форму…",
            sounds = {
				{
					path = "sound/interval_ui/lore/5.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e6,
            duration = 28 - 3 - 2,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Вслед за этим на планету началось вторжение неведомой силы — Вселенского Союза. Вторжение длилось всего 7 часов, но за это время произошло невообразимое: вся человеческая цивилизация пала. Правительства всех государств были уничтожены или капитулировали, и Союз взял под контроль Землю.",
            sounds = {
				{
					path = "sound/interval_ui/lore/6.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e7,
            duration = 28 - 3 - 2,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Лидеры Вселенского Союза выбрали самого лояльного представителя из оставшихся правящих элит, что являлся лидером одной из сверхдержав. Никто уже не скажет какой именно…На заседании ООН тот выдал приказ своему личному спец отделу о ликвидации всех лидеров государств за попытки продолжить противостоять захватчикам. Они даровали ему титул Консула.",
            sounds = {
				{
					path = "sound/interval_ui/lore/7.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e8,
            duration = 28 - 2,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Этот человек стал марионеткой Союза, представляя их интересы на Земле. Мало кто может подумать, но именно он заключил сделку о том, чтобы человечество не было уничтожено сразу же….Консул обещал мир и порядок, однако за этим скрывалась новая тирания, и человечество вступило в эпоху тотальной покорности. Началась систематическая переработка планеты, которая вскоре потеряла прежний облик, да и люди тоже его потеряли.",
            sounds = {
				{
					path = "sound/interval_ui/lore/8.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e9,
            duration = 65 - 46,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            title = "Глава 3: 2006 год",
            text = "К этому времени Земля уже почти не напоминала прежнюю. Были осушены почти все пресные источники воды и 3% мирового океана, из-за чего почти все земли превратились в необитаемые пустыни, где на миллионы километров мог приходиться только один населенный пункт.",
            sounds = {
				{
					path = "sound/interval_ui/lore/9.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e10,
            duration = 65 - 38,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Перемещения в которые стали возможными только при помощи поездов-бритв, защищенных от почти что любого внешнего воздействия, а так называемые путешествия, стали возможными лишь судоходным путем, где главным препятствием стал океан, в котором до сих пор, периодически возникали портальные штормы. И всё это лишь для того, чтобы переводить людей и важные чины в City разной степени значимости…",
            sounds = {
				{
					path = "sound/interval_ui/lore/10.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e11,
            duration = 65 - 51,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Эти города стали настоящими бастионами Союза, окруженными безжизненными пустынями и мёртвыми ландшафтами. Главным из них стал City-77, где находилась основная Цитадель и резиденция Консула.",
            sounds = {
				{
					path = "sound/interval_ui/lore/11.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e12,
            duration = 65 - 52,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Этот город стал центром нового мирового порядка, символом власти Альянса. Для поддержания порядка в городах Союз создал различные структуры.",
            sounds = {
				{
					path = "sound/interval_ui/lore/12.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e13,
            duration = 65 - 44,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "СверхЧеловеческий Отдел - главное творение, дарованное людям Союзом. Люди, что подверглись механизации перестали иметь остатки человечности. Ради пополнения армий людей забирали из собственных семей и лишали их чувств ради того, чтобы потом эта же семья стала убитой их кормильцем.",
            sounds = {
				{
					path = "sound/interval_ui/lore/13.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e14,
            duration = 65 - 51,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Самой известной и распространенной стала Гражданская Оборона — аналог полиции и спецназа. Влияние Гражданской Обороны стало настолько велико, что они могли безнаказанно убивать и калечить людей даже за утреннюю пробежку.",
            sounds = {
				{
					path = "sound/interval_ui/lore/14.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e15,
            duration = 65 - 39,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Дабы люди не знали, кто совершал столь ужасные деяния на сотрудников надевались противогазы, что искажали их голос и скрывали лицо. Именно эти маски стали предвестником ужасных перемен и искажения сути человека. Гражданская оборона стала центром принятия почти всех решений в City, но когда власть начала переходить в угоду личных потребностей командования, была создана Партия Союз.",
            sounds = {
				{
					path = "sound/interval_ui/lore/15.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e16,
            duration = 65 - 45,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Партия Союза, главы которой стали контролировать все мысли гражданских, при этом так же, как и командование Гражданской Обороны, живя в роскоши. Призванные промывать гражданам мозги, внедряя им только ПРАВИЛЬНЫЕ мысли стали двумя сторонами одной монеты.",
            sounds = {
				{
					path = "sound/interval_ui/lore/16.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e17,
            duration = 70.2 - 52,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "Некоторые пользовались своим положением, чтобы обойти законы и творить анти-коллаборационизм в умах других, развивая бандитизм ради личной выгоды, другие же начали служить Союзу как фанатики. Они избавились от лишних мыслей и если Партия им говорила 2+2=5, то они не могли принять другого хода мыслей.",
            sounds = {
				{
					path = "sound/interval_ui/lore/17.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e18,
            duration = 30,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "ГСР (Гражданская Служба Рабочих) стала основной трудовой силой, выполняющей простые работы по обслуживанию инфраструктуры и поддержанию города. Но эти слова преуменьшают реальность. На самом деле, большинство граждан трудились до смерти на заводах не столько из-за веры в идеологию, сколько из-за страха оказаться без воздуха, потерять семью или стать новым обедом для жителей Зена, ведь если ты не работаешь живым - твой труп будет работать за тебя.",
            sounds = {
				{
					path = "sound/interval_ui/lore/18.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e19,
            duration = 70.2 - 47,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "С каждым годом жизнь на Земле становилась всё более мрачной, и надежды на свободу казались практически утопией. Но в этих условиях начали зарождаться первые ячейки сопротивления, готовые бороться за будущее без так называемой поддержки Союза.",
            sounds = {
				{
					path = "sound/interval_ui/lore/19.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e20,
            duration = 50 - 31,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            title = "Глава 4: 2007 год",
            text = "Сопротивление, что ранее казалось лишь глупой попыткой изменить мир стало набирать все больший оборот. Они стали красть технологии Союза, адаптировать их, и теперь их попытки бороться начали приносить существенный вклад в надежду человечества.",
            sounds = {
				{
					path = "sound/interval_ui/lore/20.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e21,
            duration = 50 - 30,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            text = "В начале этого года сопротивление взяло под контроль City 3, сделав это тихо, проникая изнутри и беря всё под свой контроль, что стало сигналом для других сопротивленцев во всех уголках земли. И город за городом они медленно начинают вылезать из подполья и бороться с силами Союза.",
            sounds = {
				{
					path = "sound/interval_ui/lore/21.mp3",
					volume = 3,
					delay = 0
				},
			}
        }),
        CreateSlide({
            material = e22,
            duration = 50 - 39,
            fadeInDuration = 2,
            fadeOutDuration = 2,
            noLines = true,
            noSpace = true,
            text = "Кто знает, к чему это может привести и кто может в самый неудобный момент достать решающую пулю из своего черного чемодана по ту сторону нашего понимания сути вещей…",
            sounds = {
				{
					path = "sound/interval_ui/lore/22.mp3",
					volume = 3,
					delay = 0
				},
                {
					path = "sound/interval_ui/alarm/siren.wav",
					volume = 0.2,
					delay = 0.5
				},
			}
        })
    }
    
    -- Создаем анимацию волн
    local wavesAnimation = self:CreateAnimation(2, {
        target = {spacetext = 0},
        easing = "outQuint",
        bIgnoreConfig = true,
        OnComplete = function()

            -- Запускаем первый слайд
            timer.Simple(0.1, function()
                self.BoxY = 0
                self:StartNextSlide(1)
            end)
        end
    })

    -- Запускаем анимацию волн
    wavesAnimation:Fire()
end

function PANEL:PaintCurve(y, width, offset, scale)
	offset = offset or 1
	scale = scale or 32

	local points = {
		[1] = {
			x = 0,
			y = ScrH()
		}
	}

	for i = 0, waveSegments do
		local angle = math.rad((i / waveSegments) * -360)

		points[#points + 1] = {
			x = (width / waveSegments) * i,
			y = y + (math.sin(angle * 0.5 + offset) - 1) * scale
		}
	end

	points[#points + 1] = {
		x = width,
		y = ScrH()
	}

	draw.NoTexture()
	surface.DrawPoly(points)
end

function PANEL:Paint(width, height)
    local time = SysTime()
    local text = "МЕТРО 2033 РП"
    local centerY = height * self.waves[#self.waves][1] + height * 0.5
    local textWidth, textHeight
    local fft

    -- background
    if (self.bBackground) then
        surface.SetDrawColor(0, 0, 0, 255)
        surface.DrawRect(0, 0, width, height)
    end

    if (self.sunbeamOffset == 1) then
        fft = {}

        if (IsValid(self.channel)) then
            self.channel:FFT(fft, FFT_2048)

            local kick = (fft[4] or 0) * 8192
            self.kickTarget = math.Approach(self.kickTarget, kick, 8 * math.abs(kick - self.kickTarget) * FrameTime())
        end
    end

    -- waves
    for i = 1, #self.waves do
        local wave = self.waves[i]
        local ratio = i / #self.waves
        local r = ratio * 20
        local g = ratio * 20
        local b = ratio * 20

        surface.SetDrawColor(r, g, b, self.bBackground and 255 or ratio * 320)
        self:PaintCurve(height * wave[1], width, wave[2])
    end

    -- spacetext
    surface.SetFont("interval_ui.Large")
    text = "ДОБРО ПОЖАЛОВАТЬ"
    textWidth, textHeight = surface.GetTextSize(text)
    textPos = height * 0.4

    surface.SetTextColor(251, 166, 75, self.spacetext * 255)
    surface.SetTextPos(width * 0.5 - textWidth * 0.5, textPos)
    surface.DrawText(text)

    -- spacetext
    surface.SetFont("interval_ui.Medium")
    text = "ПРОБЕЛ - Начать сюжетное интро"
    textWidth, textHeight = surface.GetTextSize(text)
    textPos = height * 0.485

    surface.SetTextColor(251, 166, 75, self.spacetext * 255)
    surface.SetTextPos(width * 0.5 - textWidth * 0.5, textPos)
    surface.DrawText(text)

    -- spacetext
    surface.SetFont("interval_ui.Medium")
    text = "ENTER - Пропустить интро"
    textWidth, textHeight = surface.GetTextSize(text)
    textPos = height * 0.515

    surface.SetTextColor(251, 166, 75, self.spacetext * 255)
    surface.SetTextPos(width * 0.5 - textWidth * 0.5, textPos)
    surface.DrawText(text)

    -- title text
    surface.SetTextColor(251, 166, 75, self.sunbeamOffset * 255)
    surface.SetFont("ixIntroTitleFont")

    logoTextWidth, logoTextHeight = surface.GetTextSize(text)
    surface.SetTextPos(10, 10)
    surface.DrawText(text)

    -- escape text
    text = "Нажми ПРОБЕЛ или ENTER чтобы пропустить"
    surface.SetTextColor(146, 146, 146, self.toContinue * 195)
    surface.SetFont("ixSmallFont")

    logoTextWidth, logoTextHeight = surface.GetTextSize(text)
    surface.SetTextPos(20, 20)
    surface.DrawText(text)

    -- preslide
    surface.SetFont("interval_ui.Large")
    text = "Используй наушники для полного погружения"
    textWidth = surface.GetTextSize(text)
    textPos = height * 0.55

    surface.SetTextColor(251, 166, 75, self.preslide * 255)
    surface.SetTextPos(width * 0.5 - textWidth * 0.5, textPos)
    surface.DrawText(text)

    surface.SetDrawColor(251, 166, 75, self.preslide * 255)
    surface.SetMaterial(material)
    surface.DrawTexturedRect(textWidth * 0.63, textPos - ScreenScale(100), ScreenScale(105), ScreenScale(105))

    if not self.slides or not self.slides[1] then return end

    -- Отрисовка всех слайдов
    for i = 1, #self.slides do
        local slide = self.slides[i]
        local slideVar = "slide" .. i
        local alpha = (self[slideVar] or 0) * 255

        if alpha > 0 then
            surface.SetDrawColor(218, 208, 197, alpha)
            surface.SetMaterial(slide.material)
            surface.DrawTexturedRect(0, 0, ScrW(), ScrH())
            self:DrawSlideText(slide, alpha)
        end
    end

    surface.SetDrawColor(0, 0, 0, self.overAlpha * 255)
    surface.DrawRect(0, 0, ScrW(), ScrH())
end

function PANEL:OnKeyCodePressed(key)
    if (self.toContinue or 0) <= 0 then
        if (key == KEY_SPACE and not self.beginIntro) then
            self:BeginIntro()
            self:BeginAnimation()
        end
    else
        if (key == KEY_SPACE or key == KEY_ENTER or key == KEY_ESCAPE) then
            self:Remove()
        end
    end

	if (key == KEY_ENTER) then
		self:Remove()
	end

    if (self.StartPlay and key == KEY_SPACE) then
        for k, v in pairs(self.channels) do
            local chan = k
            self.channels[k] = nil
            chan:Stop()
        end

		self:StartNextSlide((self.currentIndex or 1) + 1)
	end
end

function PANEL:OnRemove()
	timer.Remove("ixIntroStart")
	timer.Remove("intro_force_close")

	if (IsValid(self.channel)) then
		self.channel:Stop()
	end

	if (IsValid(ix.gui.characterMenu) and not ix.gui.characterMenu.channel) then
		ix.gui.characterMenu:PlayMusic()
	end

    if IsValid(ix.gui.characterMenu) then
        ix.gui.characterMenu.mainPanel:ResetAnimation()
    end

    ix.gui.characterMenu = vgui.Create("ixCharMenu")
    ix.gui.characterMenu.mainPanel:ResetAnimation()
end

function PANEL:Remove(bForce)
    ix.gui.intro = nil
    
    -- Очищаем все таймеры
    timer.Remove("intro_force_close")
    timer.Remove("intro_timer")
    
	if (bForce) then
		BaseClass.Remove(self)
		return
	end

	if (self.bClosing) then
		return
	end

	self.bClosing = true
	self.bBackground = nil

    -- waves
    -- local animation = self:AnimateWaves(1.1, true)
	-- animation.OnComplete = function(anim, panel)
	-- 	panel:SetMouseInputEnabled(false)
	-- 	panel:SetKeyboardInputEnabled(false)
	-- end

	-- audio
	self:CreateAnimation(3, {
        easing = "inQuint",
		target = {volume = 0, overAlpha = 1},
        index = 1,

		Think = function(anim, panel)
			if (panel.channels and not table.IsEmpty(panel.channels)) then
                for k, v in pairs(panel.channels) do
                    k:SetVolume(panel.volume)
                end
			end
		end,

		OnComplete = function()
			timer.Simple(0, function()
				BaseClass.Remove(self)
                self:SetMouseInputEnabled(false)
                self:SetKeyboardInputEnabled(false)
			end)
		end
	})
end

vgui.Register("ixIntro", PANEL, "EditablePanel")

hook.Remove("Think", "ixIntroStart", function()
    if ix.IntroPlayed then return end

    if (!IsValid(ix.gui.intro)) then
        timer.Simple(0.1, function()
            local intro = vgui.Create("ixIntro")
            ix.IntroPlayed = true
        end)
    end

    hook.Remove("Think", "ixIntroStart")
end)

-- firstTimeIntroRun = firstTimeIntroRun or true
-- if IsValid(ix.gui.intro) then
-- 	ix.gui.intro:Remove()
-- 	vgui.Create("ixIntro")
-- else
--     if firstTimeIntroRun then
--         firstTimeIntroRun = false
--         vgui.Create("ixIntro")
--     end
-- end
