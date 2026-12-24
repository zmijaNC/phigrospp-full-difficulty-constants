UE = CS.UnityEngine
ResultsScreenDifficulty = ""

on("song", function(chart)
	local objects = UE.Object.FindObjectsOfType(UE.GameObject)
	for i = 1, objects.Length do
		local object = objects[i - 1]
		if object.name == "SongsLevel" then
			stop = every(0, function()
				if object:GetComponent(UE.UI.Text) ~= nil then
					object:GetComponent(UE.UI.Text).text = chart.difficulty .. " Lv. " .. song(chart.id)["charts"][chart.difficulty]["constant"]
					ResultsScreenDifficulty = object:GetComponent(UE.UI.Text).text
					stop()
				end
			end)
		end
	end
end)

on("songs", function()
	difficulty = nil
	id = nil
	stop = every(0, function()
		if phigrospp.selected() then
			local objects = UE.Object.FindObjectsOfType(UE.GameObject)
			PreviousDifficulty = difficulty
			id, difficulty = phigrospp.selected()
			OriginalSongSelect = true
			FanSongSelect = false
			for i = 1, objects.Length do
				object = objects[i - 1]
				if object.name == "phigrospp-page" then
					OriginalSongSelect = false
				end
				if object.name == "phigrospp-switch" and object:GetComponent(UE.UI.Text) ~= nil then
					if object:GetComponent(UE.UI.Text).text == "Offset" then
						FanSongSelect = true
					end
				end
			end
			if OriginalSongSelect then
				for i = 1, objects.Length do
					object = objects[i - 1]
					if object.name == "Difficulty" then
						if object:GetComponent(UE.UI.Text).text ~= "?" then
							if string.find(object:GetComponent(UE.UI.Text).text, "%.") == nil then
								if object.transform.parent.name == "EZ" or object.transform.parent.name == "HD" or object.transform.parent.name == "IN" or object.transform.parent.name == "AT" then
									local parent = object.transform.parent
									for j = 1, parent.childCount do
										local child = parent:GetChild(j - 1)
										if child.name == "LevelText" then
											if child:GetComponent(UE.UI.Text).text == "EZ" or child:GetComponent(UE.UI.Text).text == "HD" or child:GetComponent(UE.UI.Text).text == "IN" or child:GetComponent(UE.UI.Text).text == "AT" then
												if song(id)["charts"][object.transform.parent.name] ~= nil then
													object:GetComponent(UE.UI.Text).text = ("%.1f"):format(tostring(song(id)["charts"][object.transform.parent.name]["constant"]))
													if string.len(object:GetComponent(UE.UI.Text).text) > 4 then
														object:GetComponent(UE.UI.Text).fontSize = 44 - string.len(object:GetComponent(UE.UI.Text).text) * 4
													else
														object:GetComponent(UE.UI.Text).fontSize = 32
													end
												end
											end
										end
									end
								end
								if object.transform.parent.name == "Level" or object.transform.parent.name == "SelectedLevel" then
									if phigrospp.unlocked(id, difficulty) and object:GetComponent(UE.UI.Text) ~= nil then
										object:GetComponent(UE.UI.Text).text = ("%.1f"):format(tostring(song(id)["charts"][difficulty]["constant"]))
										if string.len(object:GetComponent(UE.UI.Text).text) > 4 then
											if object.transform.parent.name == "Level" then
												object:GetComponent(UE.UI.Text).fontSize = 88 - string.len(object:GetComponent(UE.UI.Text).text) * 8
											else
												object:GetComponent(UE.UI.Text).fontSize = 48 - string.len(object:GetComponent(UE.UI.Text).text) * 4
											end
										else
											if object.transform.parent.name == "Level" then
												object:GetComponent(UE.UI.Text).fontSize = 64
											else
												object:GetComponent(UE.UI.Text).fontSize = 36
											end
										end
									end
								end
								if object.transform.parent.name == "Song(Clone)" and PreviousDifficulty ~= difficulty then
									if not FanSongSelect and not string.find(id, "Nostalgia_") then
										local parent = object.transform.parent
										for j = 1, parent.childCount do
											local child = parent:GetChild(j - 1)
											if child.name == "SongName" then
												for index, value in ipairs(songs()) do
													if child:GetComponent(UE.UI.Text).text == value.name and phigrospp.unlocked(value.id, difficulty) then
														object:GetComponent(UE.UI.Text).text = ("%.1f"):format(tostring(song(value.id)["charts"][difficulty]["constant"]))
														if string.len(object:GetComponent(UE.UI.Text).text) > 3 then
															object:GetComponent(UE.UI.Text).fontSize = 72 - string.len(object:GetComponent(UE.UI.Text).text) * 8
														else
															object:GetComponent(UE.UI.Text).fontSize = 48
														end
													end
												end
											end
										end
									else
										object:GetComponent(UE.UI.Text).fontSize = 56
									end
								end
							end
						else
							if object.transform.parent.name == "Level" then
								object:GetComponent(UE.UI.Text).fontSize = 64
							end
							if object.transform.parent.name == "Song(Clone)" then
								object:GetComponent(UE.UI.Text).fontSize = 48
							end
							if object.transform.parent.name == "SelectedLevel" then
								object:GetComponent(UE.UI.Text).fontSize = 36
							end
						end
					end
				end
			end
		else
			stop()
		end
	end)
end)

on("finish", function()
	stop = every(0, function()
		local objects = UE.Object.FindObjectsOfType(UE.GameObject)
		for i = 1, objects.Length do
			local object = objects[i - 1]
			if object.name == "Difficulty" then
				if object:GetComponent(UE.UI.Text) ~= nil then
					if object:GetComponent(UE.UI.Text).text ~= nil then 
						object:GetComponent(UE.UI.Text).text = ResultsScreenDifficulty
						stop()
					end
				end
			end
		end
	end)
end)