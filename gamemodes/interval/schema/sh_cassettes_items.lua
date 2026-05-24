local ITEMS = {}

local function SoundDuration(sDuration)
    local TEMP_SPLITTABLE = {}
    table.Add(TEMP_SPLITTABLE, string.Split(sDuration, ":"))
    local TEMP_SPLITMINUTES = tonumber(TEMP_SPLITTABLE[1]) * 60

    return TEMP_SPLITMINUTES + tonumber(TEMP_SPLITTABLE[2])
end
ITEMS.cassete_shut = {
	["name"] = "Сборник песен 'Молчат дома'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = "Сборник из восьми песен группы 'Молчат дома'",
	["width"] = 1,
	["height"] = 1,
	["music"] = {
		["Дома молчат"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/veh39mdb1fx9lk07hkh5c/sound1r.mp3?rlkey=s4i7uaxpe1mrdvxyljpssnqvh&st=glc7l6a2&dl=0",
			duration = 177,
			volume = 0.09
		},
		["Клетка"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/f61ofgjux9l1mjltnqkep/.mp3?rlkey=d9tdwrw3xydsr50424me6ohf0&st=m0loupd7&dl=0",
			duration = 283,
			volume = 0.09
		},
		["Крыши"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/nfc1fzmh4qcxdw33sslit/sound3r.mp3?rlkey=lx1fbjeziynzr1ks0ljsesvu7&st=giwzlojp&dl=0",
			duration = 168,
			volume = 0.09
		},
		["Люди надоели"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/upgu9jtd2e8adxkx0u5tc/.mp3?rlkey=9s1ctcymg1lb0d07a4fmmwgt6&st=325e1i35&dl=0",
			duration = 178,
			volume = 0.09
		},
		["На дне"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/jw5n3tp0m13n62wp8mhgo/.mp3?rlkey=qhwu0xmy560hf60oiso4pvph2&st=qeapoxkg&dl=0",
			duration = 247,
			volume = 0.09
		},
		["Утонуть"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/16ltyj8hgwbl3npddtvj7/.mp3?rlkey=fg0fe0q907isia8b888yd2g7n&st=87bqg26z&dl=0",
			duration = 344,
			volume = 0.09
		},
		["Печаль"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/l93qugjlnll4zeojtewhy/.mp3?rlkey=oxwd52667nvyq5rfh2fhs5n1r&st=7b7rg3dd&dl=0",
			duration = 251,
			volume = 0.09
		},
		["Я буду жить для тебя"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/qnxm7fbh93d0hm73wnjjz/.mp3?rlkey=tdvx0a8dwoyg3xl79zb4ogth9&st=z8i44rbt&dl=0",
			duration = 238,
			volume = 0.09
		}
	}
}

ITEMS.cassete_thans = {
	["name"] = "Сборник песен 'Солянка №397",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = "Сборник из непонятно чего",
	["width"] = 1,
	["height"] = 1,
	["price"] = 640,
	["music"] = {
        ["Улица восток запомню"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/79rfjrwjltte446ge0rkv/.mp3?rlkey=58n8pj8ktsfhtiicgon3yzisn&st=eqonf6i8&dl=0",
			duration = 185,
			volume = 0.09
		},
        ["Ты не верь слезам"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/c0mqe9jpxwvp3afxrv7wd/.mp3?rlkey=0g4kkez65dvj4tjn8h1e23cgv&st=x9cakb7f&dl=0",
			duration = 163,
			volume = 0.09
		},
        ["Темная ночь"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/uucw2yt1wco4akok2pbns/.mp3?rlkey=yimi01j0c3tty6q39vscykt97&st=o912eqpf&dl=0",
			duration = 168,
			volume = 0.09
		},
        ["Следи за собой"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/y97a40qpi0zeyuxl6atnx/.mp3?rlkey=vo89p6peg3dyr838bgpuncqri&st=ii2ebcak&dl=0",
            duration = SoundDuration("5:33"),
			volume = 0.09
		},
        ["Пластинки"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/4cvbsjgvolin2332akbyv/.mp3?rlkey=p7vp5bul14911eacckxoz7bar&st=7kgvqphg&dl=0",
            duration = SoundDuration("2:23"),
			volume = 0.09
		},
        ["Питбуль эй детка"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/2fgb730047bkmu2yqf8np/.mp3?rlkey=o3uomosy2x67h8ckva57l6wth&st=2l53eo55&dl=0",
			duration = 204,
			volume = 0.09
		},
        ["Молодость"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/lfv140a9ixasdboijmx5e/.mp3?rlkey=2ab3gwcfflw1dzia0dnrqkhjg&st=aelyngur&dl=0",
			duration = 150,
			volume = 0.09
		},
		["Вулкан"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/72us09yhjlocqz37zvcsn/.mp3?rlkey=58z662c5mth990hhbugk09buc&st=sr7fpliu&dl=0",
			duration = 237,
			volume = 0.09
		}
	}
}

ITEMS.cassete_letov = {
	["name"] = "Сборник песен 'Егор Летов'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = "Сборник из восьми песен исполнителя Егора Летова",
	["width"] = 1,
	["height"] = 1,
	["music"] = {
		["Солдатами не рождаются"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/dj69u5ikfn1vh9t5k75ei/.mp3?rlkey=25eplcu66o0hzleksf6bmi9n1&st=4xnweq1h&dl=0",
            duration = SoundDuration("2:18"),
			volume = 0.09
		},
		["Все идет по плану"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/fw9scx8dq5ck4h10rw9pb/.mp3?rlkey=h6vm1frjaa5qroyyrcl89bfpr&st=mfi9t0o7&dl=0",
            duration = SoundDuration("3:07"),
			volume = 0.09
		},
		["Моя оборона"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/hyy822telpsu5w0pyhd9m/.mp3?rlkey=zturzrtghwcetn3jdv1gsop7r&st=ys753o8e&dl=0",
            duration = SoundDuration("2:47"),
			volume = 0.09
		},
		["Любо"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/tro3r32j24ucbt1lks7rj/.mp3?rlkey=l8lpo51qa2fg9lniawa7stowb&st=r71d3kew&dl=0",
            duration = SoundDuration("2:41"),
			volume = 0.09
		},
		["Государство"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/2vpnynlh72w5st04hkquc/.mp3?rlkey=u1k82niu3fflo5s5mvoffaflb&st=wrqb1c7v&dl=0",
            duration = SoundDuration("1:51"),
			volume = 0.09
		},
		["Он увидел солнце"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/72dwybwb89rbtruhqo0xp/.mp3?rlkey=51sjjdfctyar5a85txoqdj6a9&st=x0k540zr&dl=0",
            duration = SoundDuration("2:38"),
			volume = 0.09
		},
		["Зоопарк"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/3rw6u5xnk09djn22cpul8/.mp3?rlkey=de0ij86lzmd43rsdhu6hqcypj&st=bc7pr81u&dl=0",
            duration = SoundDuration("2:00"),
			volume = 0.09
		},
		["Все как у людей"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/a9c7itug5eznc28lclnjj/.mp3?rlkey=5pcwhdvil9hvjoqglwy5wcmf2&st=r24i2ckk&dl=0",
            duration = SoundDuration("4:17"),
			volume = 0.09
		}
	}
}
ITEMS.cassete_molchatdoma = {
	["name"] = "Сборник песен 'Король и Шут'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = "Сборник из восьми песен группы 'Король и Шут'. Надпись на кассете гласит: 'Горшок жив!'",
	["width"] = 1,
	["height"] = 1,
	["music"] = {
		["Прыгнуть со скалы"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/y4dgrs9481xf1gq21o258/.mp3?rlkey=9uq7lepx5ii9jkjqzz5jkbn3r&st=wgdoecu8&dl=0",
			duration = 192,
			volume = 0.09
		},
		["Кукла колдуна"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/xlpdn1x8uaw0tyi3uzr8a/.mp3?rlkey=v8wssagmeh6ysk76ovsihhczg&st=ndlhtp54&dl=0",
			duration = 206,
			volume = 0.09
		},
		["Лесник"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/fp75gwz49xo9eqnmmu660/.mp3?rlkey=fgajlitbfvedtqe1fab09evp7&st=25wdntoa&dl=0",
			duration = 191,
			volume = 0.09
		},
		["Проклятый старый дом"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/u1miug2llalbwl5xfrstv/.mp3?rlkey=365xrnazxv5hph01rp56oivc3&st=tz6z94ox&dl=0",
			duration = 257,
			volume = 0.09
		},
		["Мёртвый анархист"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/jd9v78wbhme57yjil8cp2/.mp3?rlkey=u0msvmlk2ir0tnku1w5febsgc&st=qzbgwaq1&dl=0",
			duration = 271,
			volume = 0.09
		},
		["Камнем по голове"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/xplp6gdj3ahpzcywlw060/.mp3?rlkey=pyvnthm3tm8whw5jgbg6hg5km&st=ka0iraiw&dl=0",
			duration = 157,
			volume = 0.09
		},
		["Ром"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/4st9ju9ad6sltzjk8empt/.mp3?rlkey=b10xd9cayud0fe0esmioaeun1&st=hm45wrte&dl=0",
			duration = 161,
			volume = 0.09
		},
		["Северный флот"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/euq7dfzp0st6qqltnvapy/.mp3?rlkey=tzt32ixnd8755lhygvocielc2&st=j070xl2y&dl=0",
			duration = 130,
			volume = 0.09
		}
	}
}
ITEMS.cassete_uvula = {
	["name"] = "Сборник песен 'Увула'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = "Сборник из восьми песен группы 'Увула'",
	["width"] = 1,
	["height"] = 1,
	["music"] = {
        ["Пульс"] = {
			url = "uvula-puls_mufm.me.mp3",
			duration = 150.6,
			volume = 0.09
		},
        ["Ты и твоя тень"] = {
			url = "https://cdn.voidline.rocks/kassets/uvula/uvula-puls_mufm.me.mp3",
			duration = 207.6,
			volume = 0.09
		},
        ["Пепел"] = {
			url = "https://cdn.voidline.rocks/kassets/uvula/uvula---pepel.mp3",
			duration = 258,
			volume = 0.09
		},
        ["Увидел другой"] = {
			url = "https://cdn.voidline.rocks/kassets/uvula/uvula---uvidel-drugoj.mp3",
			duration = 256.8,
			volume = 0.09
		},
        ["Верь мне"] = {
			url = "https://cdn.voidline.rocks/kassets/uvula/y2mate.com---uvula--ver-mne--On-Air-BLACK_320kbps.mp3",
			duration = 213.6,
			volume = 0.09
		},
        ["Не для меня"] = {
			url = "https://cdn.voidline.rocks/kassets/uvula/Uvula-Ne-dlya-menya.mp3",
			duration = 246,
			volume = 0.09
		},
        ["Нам остается лишь ждать"] = {
			url = "https://cdn.voidline.rocks/kassets/uvula/uvula---nam-ostaetsja-lish-zhdat.mp3",
			duration = 205.2,
			volume = 0.09
		},
        ["Мы"] = {
			url = "https://cdn.voidline.rocks/kassets/uvula/Uvula-Myi.mp3",
			duration = 261.6,
			volume = 0.09
		}
	}
}
ITEMS.cassete_peremotka = {
	["name"] = "Сборник песен 'Перемотка'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = "Сборник из восьми песен группы 'Перемотка'",
	["width"] = 1,
	["height"] = 1,
	["music"] = {
        ["Встречная"] = {
			url = "https://cdn.voidline.rocks/kassets/peremotka/peremotka---vstrechnaja.mp3",
			duration = 240.6,
			volume = 0.09
		},
        ["Просвет"] = {
			url = "https://cdn.voidline.rocks/kassets/peremotka/peremotka---prosvet.mp3",
			duration = 149.4,
			volume = 0.09
		},
        ["Стреляй"] = {
			url = "https://cdn.voidline.rocks/kassets/peremotka/Peremotka_-_Strelyay.mp3",
			duration = 307.2,
			volume = 0.09
		},
        ["Я видел сон"] = {
			url = "https://cdn.voidline.rocks/kassets/peremotka/peremotka---ja-videl-son.mp3",
			duration = 209.4,
			volume = 0.09
		},
        ["Старое кино"] = {
			url = "https://cdn.voidline.rocks/kassets/peremotka/peremotka---staroe-kino.mp3",
			duration = 246.6,
			volume = 0.09
		},
        ["Первый снег"] = {
			url = "https://cdn.voidline.rocks/kassets/peremotka/peremotka---pervyj-sneg.mp3",
			duration = 155.4,
			volume = 0.09
		},
        ["Край"] = {
			url = "https://cdn.voidline.rocks/kassets/peremotka/peremotka---kraj.mp3",
			duration = 187.2,
			volume = 0.09
		},
        ["Очнись"] = {
			url = "https://cdn.voidline.rocks/kassets/peremotka/peremotka---ochnis.mp3",
			duration = 243.6,
			volume = 0.09
		}
	}
}
ITEMS.cassete_buerak = {
	["name"] = "Сборник песен 'Буерак'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = "Сборник из восьми песен группы 'Буерак'",
	["width"] = 1,
	["height"] = 1,
	["music"] = {
        ["Спортивные очки"] = {
			url = "buerak-sportivnye-ochki.mp3",
			duration = 132.6,
			volume = 0.09
		},
        ["Страсть к курению"] = {
			url = "https://cdn.voidline.rocks/kassets/Buerak/buerak-strast-k-kureniju-Remastered.mp3",
			duration = 126,
			volume = 0.09
		},
        ["Танцы по просчёту"] = {
			url = "https://cdn.voidline.rocks/kassets/Buerak/buerak---tancy-po-raschetu.mp3",
			duration = 181.2,
			volume = 0.09
		},
        ["Корень имбиря"] = {
			url = "https://cdn.voidline.rocks/kassets/Buerak/buerak---koren-imbirja-mp3-2020.com.mp3",
			duration = 155.4,
			volume = 0.09
		},
        ["На старых сидениях кинотеатра"] = {
			url = "https://cdn.voidline.rocks/kassets/Buerak/1576232865_buerak-na-staryh-sideniyah-kinoteatra.mp3",
			duration = 204.6,
			volume = 0.09
		},
        ["Шаги"] = {
			url = "https://cdn.voidline.rocks/kassets/Buerak/buerak---shagi.mp3",
			duration = 148.8,
			volume = 0.09
		},
        ["Кожаные туфли"] = {
			url = "https://cdn.voidline.rocks/kassets/Buerak/buerak---kozhanye-tufli.mp3",
			duration = 146.4,
			volume = 0.09
		},
        ["Советский парфюм"] = {
			url = "https://cdn.voidline.rocks/kassets/Buerak/buerak---sovetskij-parfjum-mp3-2020.com.mp3",
			duration = 141.6,
			volume = 0.09
		}
	}
}
ITEMS.cassete_stupin = {
	["name"] = "Сборник песен 'Классические 70-х'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = "Сборник из восьми классик семидесятых.",
	["width"] = 1,
	["height"] = 1,
	["music"] = {
        ["Богатые истории"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/65e734gwv68toe64xorpi/.mp3?rlkey=mppkz0wq20op92v366c53i3fi&st=05d51de0&dl=0",
			duration = 119,
			volume = 0.09
		},
        ["Двигаемся дальше"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/26scga7y5twjz0c7rys82/.mp3?rlkey=ue6wssyekjfuqkefuhek29msx&st=dzzdye7f&dl=0",
			duration = 130,
			volume = 0.09
		},
        ["Здравствуй брат"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/tdb3qm5gkqwrfae56vg22/.mp3?rlkey=or48kz1e68cdspqqzggsnqu0h&st=xim8sm04&dl=0",
			duration = 209,
			volume = 0.09
		},
        ["Какой чудесный мир"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/1c6at6f0sar5uf1558p09/.mp3?rlkey=q7kvdol1e3gldrpfyfouqw507&st=dpkbjkpv&dl=0",
			duration = 138,
			volume = 0.09
		},
        ["Помечтай немного помечтай обо мне"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/3a4u62jy03bp9vzi9e8bh/.mp3?rlkey=0vu6e90dmro4ygv7hgqkka1xq&st=frr96byq&dl=0",
			duration = 196,
			volume = 0.09
		},
        ["Прекрасный роман"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/a63dbg8t73fufnjgco8st/.mp3?rlkey=hrzxqx277pficzxsjkbowvxt2&st=267cc2nv&dl=0",
			duration = 231,
			volume = 0.09
		},
        ["Привет долли"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/i26rxv4mszm44x2qahd7r/.mp3?rlkey=ne8x7qmo0cg9svddst5ufv4zq&st=2dlg3ctg&dl=0",
			duration = 144,
			volume = 0.09
		},
        ["Световые изгибы"] = {
			url = "https://dl.dropboxusercontent.com/scl/fi/1hlo6zczxu9vaam8z2vpx/.mp3?rlkey=5osyudcbsupn7xrvqdhvdaosz&st=b7ht6e64&dl=0",
			duration = 133,
			volume = 0.09
		}
	}
}
ITEMS.cassete_visotsckiy = {
	["name"] = "Сборник песен 'Владимир Высоцкий'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = "Сборник из восьми песен исполнителя Владимира Высоцкого",
	["width"] = 1,
	["height"] = 1,
	["music"] = {
        ["Кругом пятьсот"] = {
			url = "https://cdn.voidline.rocks/kassets/Vladimir Vysoktsky/vladimir-vysockiy_-_krugom-pyatsot.mp3",
			duration = 180.6,
			volume = 0.09
		},
        ["Охота на волков"] = {
			url = "https://cdn.voidline.rocks/kassets/Vladimir Vysoktsky/vladimir-vysockiy_-_ohota-na-volkov.mp3",
			duration = 192,
			volume = 0.09
		},
        ["Я не люблю"] = {
			url = "https://cdn.voidline.rocks/kassets/Vladimir Vysoktsky/v.vysockij-ja-ne-ljublju.mp3",
			duration = 121.8,
			volume = 0.09
		},
        ["Он не вернулся из боя"] = {
			url = "https://cdn.voidline.rocks/kassets/Vladimir Vysoktsky/vladimir-vysockij-on-ne-vernulsja-iz-boja.mp3",
			duration = 192,
			volume = 0.09
		},
        ["Здесь вам не равнина"] = {
			url = "https://cdn.voidline.rocks/kassets/Vladimir Vysoktsky/vladimir-vysockij-zdes-vam-ne-ravnina.mp3",
			duration = 124.8,
			volume = 0.09
		},
        ["Песня о друге"] = {
			url = "https://cdn.voidline.rocks/kassets/Vladimir Vysoktsky/vladimir-vysockij-pesnja-o-druge.mp3",
			duration = 91.8,
			volume = 0.09
		},
        ["Кони привередливые"] = {
			url = "https://cdn.voidline.rocks/kassets/Vladimir Vysoktsky/vladimir-vysockiy_-_koni-priveredlivye.mp3",
			duration = 268.2,
			volume = 0.09
		},
        ["Москва - Одесса"] = {
			url = "https://cdn.voidline.rocks/kassets/Vladimir Vysoktsky/vladimir-vysockij-moskva-odessa.mp3",
			duration = 154.8,
			volume = 0.09
		}
	}
}
ITEMS.cassete_nineteen = {
	["name"] = "Сборник песен 'Хиты 90-х'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = "Сборник из шестнадцати песен 'Хиты 90-х'",
	["width"] = 1,
	["height"] = 1,
	["price"] = 640,
	["music"] = {
        ["Би-2 - Мой рок-н-ролл"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/bi-2-_-chicherina---moj-rok-n-roll.mp3",
			duration = 388.8,
			volume = 0.09
		},
        ["Би-2 - Компромисс"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/bi-2---kompromiss.mp3",
			duration = 256.2,
			volume = 0.09
		},
        ["Альянс - На заре"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/aljans---zvuki-na-zare.mp3",
			duration = 325.2,
			volume = 0.09
		},
        ["Смысловые галлюцинации - Вечно пьяный"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/smyslovye-galljucinacii---vechno-molodoj.mp3",
			duration = 187.2,
			volume = 0.09
		},
        ["Алиса - Трасса Е-95"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/alisa---trassa-e-95.mp3",
			duration = 194.4,
			volume = 0.09
		},
        ["7Б - Молодые ветра"] = {
			url = "7b---molodye-vetra.mp3",
			duration = 254.4,
			volume = 0.09
		},
        ["Любэ - Комбат"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/ljube---kombat.mp3",
			duration = 303,
			volume = 0.09
		},
        ["Кино - Следи за собой"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/kino---sledi-za-soboj.mp3",
			duration = 274.2,
			volume = 0.09
		},
		["Кино - Раньше в твоих глазах"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/viktor-coj---ranshe-v-tvoih-glazah.mp3",
			duration = 133.8,
			volume = 0.09
		},
		["АукцЫон - Дорога"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/aukcyon---doroga.mp3",
			duration = 186,
			volume = 0.09
		},
		["Мумий Тролль - Утекай"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/mumij-troll---utekaj.mp3",
			duration = 136.2,
			volume = 0.09
		},
		["Наутилус Помпилиус - Скованные одной цепью"] = {
			url = "nautilus-pompilius---skovannye-odnoj-cepju.mp3",
			duration = 210,
			volume = 0.09
		},
		["Александр Иванов - Бледный бармен"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/aleksandr-ivanov---blednyj-barmen.mp3",
			duration = 192,
			volume = 0.09
		},
		["Александр Иванов - Боже, какой пустяк"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/aleksandr-ivanov---bozhe-kakoj-pustjak.mp3",
			duration = 314.4,
			volume = 0.09
		},
		["Сектор Газа - Туман"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/sektor-gaza---tuman.mp3",
			duration = 206.4,
			volume = 0.09
		},
		["Михаил Боярский - Зеленоглазое такси"] = {
			url = "https://cdn.voidline.rocks/kassets/hits-90/mihail-bojarskij---zelenoglazoe-taksi.mp3",
			duration = 313.2,
			volume = 0.09
		}
	}
}

ITEMS.cassete_zarubeznie = {
	["name"] = "Сборник песен 'Зарубежные хиты'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = "Сборник из шестнадцати песен 'Зарубежные хиты'",
	["width"] = 1,
	["height"] = 1,
	["price"] = 640,
	["music"] = {
        ["Bad Boys Blue - Pretty Young Girl"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Bad-Boys-Blue---Pretty-Young-Girl.mp3",
			duration = 240,
			volume = 0.09
		},
        ["Boney M. - Rasputin"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Boney-M.---Rasputin.mp3",
			duration = 331.8,
			volume = 0.09
		},
        ["Modern Talking - Brother Louie"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Modern-Talking---Brother-Louie.mp3",
			duration = 202.8,
			volume = 0.09
		},
        ["Silent Circle - Touch in the Night"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Silent-Circle---Touch-In-The-Night.mp3",
			duration = 311.4,
			volume = 0.09
		},
        ["Modern Talking - Cheri Cheri Lady"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Modern-Talking---Cheri-Cheri-Lady.mp3",
			duration = 206.4,
			volume = 0.09
		},
        ["Modern Talking - You're My Hear, You're My Soul"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Modern-Talking----You_re-My-Heart-You_re-My-Soul.mp3",
			duration = 321,
			volume = 0.09
		},
        ["C.C. Catch - Cause You Are Young"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/C.C.Catch---_Cause-You-Are-Young.mp3",
			duration = 196.8,
			volume = 0.09
		},
        ["Ace of Base - Beautiful Life"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Ace-Of-Base---Beautiful-Life.mp3",
			duration = 203.4,
			volume = 0.09
		},
		["Bon Jovi - Livin' On A Prayer"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Bon-Jovi---Livin_-On-A-Prayer.mp3",
			duration = 246,
			volume = 0.09
		},
		["Bon Jovi - It's My Life"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Bon-Jovi---It_s-My-Life.mp3",
			duration = 206.4,
			volume = 0.09
		},
		["Rammstein - Sonne"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Rammstein---Sonne.mp3",
			duration = 259.8,
			volume = 0.09
		},
		["System of a Down - Chop Suey!"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/System-of-A-Down---Chop-Suey.mp3",
			duration = 198,
			volume = 0.09
		},
		["Mika - Relax, take it easy"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Mika---Relax-Take-It-Easy.mp3",
			duration = 258,
			volume = 0.09
		},
		["Survivor - Eye of the tiger"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Survivor---Eye-Of-The-Tiger.mp3",
			duration = 240,
			volume = 0.09
		},
		["Wham! - Last Christmas"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Wham---Last-Christmas.mp3",
			duration = 387,
			volume = 0.09
		},
		["Michael Jackson - Billie Jean"] = {
			url = "https://cdn.voidline.rocks/kassets/Zarubejnii/Michael-Jackson---Billie-Jean.mp3",
			duration = 271.8,
			volume = 0.09
		}
	}
}

ITEMS.cassete_metro2033 = {
	["name"] = "Сборник песен 'Метро 2033'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = [[Сборник из шести песен из компьютерной игры 'Metro 2033’.]],
	["width"] = 1,
	["height"] = 1,
	["price"] = 640,
	["music"] = {
		["Придорожная закусочная"] = {
            url = "https://dl.dropboxusercontent.com/scl/fi/xzinwp447y9b7aj6zf33e/.mp3?rlkey=19scksujjdo40vtq3kzwoao63&st=78wovmqp&dl=0",
            duration = SoundDuration("2:18"),
            volume = 0.09
        },
		["Отправление"] = {
            url = "https://dl.dropboxusercontent.com/scl/fi/8vr4044ckxzaem0kmcy01/.mp3?rlkey=lv31fhzsu3s81hjqv9z8e5r5b&st=tg2rqgyl&dl=0",
            duration = SoundDuration("1:01"),
            volume = 0.09
        },
		["Ночи в пригороде"] = {
            url = "https://dl.dropboxusercontent.com/scl/fi/kx5428ielk3o95jt19o7x/.mp3?rlkey=2d6xty1cd19mvxe9gu6wpstiq&st=rkp7745m&dl=0",
            duration = SoundDuration("1:44"),
            volume = 0.09
        },
		["Струны души"] = {
            url = "https://dl.dropboxusercontent.com/scl/fi/p2csa2mnbzr0bhjlxi3y7/.mp3?rlkey=v27ntl6fl276lnr7829di4ik9&st=id4gwm4e&dl=0",
            duration = SoundDuration("1:07"),
            volume = 0.09
        },
		["Утренний кофе"] = {
            url = "https://dl.dropboxusercontent.com/scl/fi/p2csa2mnbzr0bhjlxi3y7/.mp3?rlkey=v27ntl6fl276lnr7829di4ik9&st=qhtnb0ol&dl=0",
            duration = SoundDuration("1:45"),
            volume = 0.09
        },
		["Симптомы прошлого"] = {
            url = "https://dl.dropboxusercontent.com/scl/fi/28sa5v0bt4nj2x7uuddjd/.mp3?rlkey=9xr3ix8ao9ukjsa97paeqtv8m&st=aov8wdy4&dl=0",
            duration = SoundDuration("0:35"),
            volume = 0.09
        },
	}
}

ITEMS.cassete_metro2033lastlight = {
	["name"] = "Сборник песен 'Луч надежды'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = [[Сборник из десяти песен из компьютерной игры 'Metro Last Light’.]],
	["width"] = 1,
	["height"] = 1,
	["price"] = 640,
	["music"] = {
		["Луч надежды (пианино)"] = {
            url = "https://cdn.voidline.rocks/kassets/LastLight/Lych_nadejdi_piano.mp3",
            duration = SoundDuration("1:00"),
            volume = 0.09
        },
		["Мёбиус"] = {
            url = "https://cdn.voidline.rocks/kassets/LastLight/Mobius.mp3",
            duration = SoundDuration("2:51"),
            volume = 0.09
        },
		["Прощание"] = {
            url = "https://cdn.voidline.rocks/kassets/LastLight/Proshanie.mp3",
            duration = SoundDuration("2:29"),
            volume = 0.09
        },
		["Рыбацкая полька"] = {
            url = "https://cdn.voidline.rocks/kassets/LastLight/Rybackya_polka.mp3",
            duration = SoundDuration("1:41"),
            volume = 0.09
        },
		["Сердце в бутылке"] = {
            url = "https://cdn.voidline.rocks/kassets/LastLight/Serdce_v_bytilke.mp3",
            duration = SoundDuration("1:54"),
            volume = 0.09
        },
		["В закат"] = {
            url = "https://cdn.voidline.rocks/kassets/LastLight/V_zakat.mp3",
            duration = SoundDuration("1:46"),
            volume = 0.09
        },
		["Виртуозы"] = {
            url = "https://cdn.voidline.rocks/kassets/LastLight/Virtyozi.mp3",
            duration = SoundDuration("1:26"),
            volume = 0.09
        },
		["За красным занавесом"] = {
            url = "https://cdn.voidline.rocks/kassets/LastLight/Za_krasnim_zanavesom.mp3",
            duration = SoundDuration("2:17"),
            volume = 0.09
        },
		["Каприс № 24"] = {
            url = "https://cdn.voidline.rocks/kassets/LastLight/Kapris_24.mp3",
            duration = SoundDuration("2:09"),
            volume = 0.09
        },
		["Луч надежды (гитара)"] = {
            url = "https://cdn.voidline.rocks/kassets/LastLight/Lych_nadejdi_guitar.mp3",
            duration = SoundDuration("1:04"),
            volume = 0.09
        },
	}
}

ITEMS.cassete_metroexodus = {
	["name"] = "Сборник песен 'Исход'",
	["model"] = "models/devcon/mrp/props/casette.mdl",
	["description"] = [[Сборник из восьми песен из компьютерной игры 'Metro Exodus’.]],
	["width"] = 1,
	["height"] = 1,
	["price"] = 640,
	["music"] = {
		["Еще один шаг"] = {
            url = "https://cdn.voidline.rocks/kassets/Exodus/Eshe_odin_shag.mp3",
            duration = SoundDuration("3:24"),
            volume = 0.09
        },
		["Лесное братство"] = {
            url = "https://cdn.voidline.rocks/kassets/Exodus/Lesnoe_bratstvo.mp3",
            duration = SoundDuration("3:34"),
            volume = 0.09
        },
		["Мираж Каспия"] = {
            url = "https://cdn.voidline.rocks/kassets/Exodus/Miraj_Kaspiya.mp3",
            duration = SoundDuration("4:02"),
            volume = 0.09
        },
		["Новый дом"] = {
            url = "https://cdn.voidline.rocks/kassets/Exodus/Noviy_dom.mp3",
            duration = SoundDuration("1:48"),
            volume = 0.09
        },
		["Предчувствие"] = {
            url = "https://cdn.voidline.rocks/kassets/Exodus/Predchyvstvie.mp3",
            duration = SoundDuration("4:17"),
            volume = 0.09
        },
		["Блюз"] = {
            url = "https://cdn.voidline.rocks/kassets/Exodus/Blues.mp3",
            duration = SoundDuration("1:10"),
            volume = 0.09
        },
		["Между жизнью и смертью"] = {
            url = "https://cdn.voidline.rocks/kassets/Exodus/Mejdy_jisniy_i_smertiy.mp3",
            duration = SoundDuration("2:13"),
            volume = 0.09
        },
		["Наперегонки с судьбой"] = {
            url = "https://cdn.voidline.rocks/kassets/Exodus/Naperegonki_s_sydboi.mp3ч",
            duration = SoundDuration("4:21"),
            volume = 0.09
        }, 
	}
}

for k, v in pairs(ITEMS) do
    local ITEM = ix.item.Register(k, nil, false, nil, true)
    ITEM.name = v.name
    ITEM.model = v.model
    ITEM.description = v.description
    ITEM.category = v.category or "Музыкальные кассеты"
    ITEM.width = v.width or 1
    ITEM.height = v.height or 1
    ITEM.price = v.price or 480
    ITEM.music = v.music or nil
    ITEM.OnRun = v.OnRun or nil
    ITEM.OnCanRun = v.OnCanRun or nil
    ITEM.saveOnRestart = false
    ITEM.saveOnDeath = true
    ITEM.noSpawn = true
    ITEM.removeable = true

    if v.iconCam then
        ITEM.iconCam = v.iconCam
    end

    function ITEM:GetDescription()
        local music = {}
        for k, v in pairs(self.music) do
            music[#music + 1] = "- " .. k
        end

        return self.description .. "\n" .. "Кассета вмещает в себя следующие треки:\n" .. table.concat(music, "\n")
    end

    if (CLIENT) then
        hook.Add("PopulateItemTooltip", "cobalt.CassettesPopulate", function(tooltip, item)
            if item.category ~= "Музыкальные кассеты" then
                return
            end

            local panel = tooltip:AddRowAfter("description", "Durability")
            local maxDurability = 300
            local durability = item:GetData("Durability", maxDurability)

            panel:SetText(Format("%s: %s из %s", "Осталось использований", durability, maxDurability))
            panel:SetBackgroundColor(Color(219, 63, 52))
            panel:SizeToContents()
        end)

        -- Draw camo if it is available.
        function ITEM:PaintOver(item, w, h)
            local maxDurability = 300
            local durability = item:GetData("Durability", maxDurability)
            local durabilityPercent = math.Clamp(durability / maxDurability, 0, maxDurability)

            if (durabilityPercent > 0) then
                surface.SetDrawColor(Color(204, 190, 65))
                surface.DrawRect(0, h - 2, w * durabilityPercent, 2)
            end
        end
    end
end