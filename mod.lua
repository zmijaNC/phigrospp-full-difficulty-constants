on("song", function(chart)
	local UE = CS.UnityEngine
	local objects = UE.Object.FindObjectsOfType(UE.GameObject)
	for i = 1, objects.Length do
		local object = objects[i - 1]
		if object.name == "SongsLevel" then
			stop = every(0, function()
				if object:GetComponent(UE.UI.Text) ~= nil then
					object:GetComponent(UE.UI.Text).text = chart.difficulty .. " Lv. " .. song(chart.id)["charts"][chart.difficulty]["constant"]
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
			local UE = CS.UnityEngine
			local objects = UE.Object.FindObjectsOfType(UE.GameObject)
			PreviousDifficulty = difficulty
			PreviousId = id
			id, difficulty = phigrospp.selected()
			OriginalSongSelect = true
			for i = 1, objects.Length do
				if objects[i - 1].name == "phigrospp-page" then
					OriginalSongSelect = false
				end
			end
			if OriginalSongSelect then
				for i = 1, objects.Length do
					object = objects[i - 1]
					if object.name == "Difficulty" then
						if object:GetComponent(UE.UI.Text).text ~= "?" then
							if PreviousDifficulty ~= difficulty or PreviousId ~= id or string.len(object:GetComponent(UE.UI.Text).text) < 3 then
								if object.transform.parent.name == "EZ" or object.transform.parent.name == "HD" or object.transform.parent.name == "IN" or object.transform.parent.name == "AT" then
									local parent = object.transform.parent
									for j = 1, parent.childCount do
										local child = parent:GetChild(j - 1)
										if child.name == "LevelText" then
											if child:GetComponent(UE.UI.Text).text == "EZ" or child:GetComponent(UE.UI.Text).text == "HD" or child:GetComponent(UE.UI.Text).text == "IN" or child:GetComponent(UE.UI.Text).text == "AT" then
												if song(id)["charts"][object.transform.parent.name] ~= nil then
													object:GetComponent(UE.UI.Text).text = ("%.1f"):format(tostring(song(id)["charts"][object.transform.parent.name]["constant"]))
												end
											end
										end
									end
								end
								if object.transform.parent.name == "Level" or object.transform.parent.name == "SelectedLevel" then
									if phigrospp.unlocked(id, difficulty) and object:GetComponent(UE.UI.Text) ~= nil then
										object:GetComponent(UE.UI.Text).text = ("%.1f"):format(tostring(song(id)["charts"][difficulty]["constant"]))
									end
								end
							end
							if object.transform.parent.name == "Song(Clone)" and PreviousDifficulty ~= difficulty then
								local parent = object.transform.parent
								for j = 1, parent.childCount do
									local child = parent:GetChild(j - 1)
									if child.name == "SongName" then
										for index, value in ipairs(songs()) do
											if child:GetComponent(UE.UI.Text).text == value.name and phigrospp.unlocked(value.id, difficulty) then
												object:GetComponent(UE.UI.Text).text = ("%.1f"):format(tostring(song(value.id)["charts"][difficulty]["constant"]))
												if string.len(object:GetComponent(UE.UI.Text).text) > 3 then
													object:GetComponent(UE.UI.Text).fontSize = 40
												else
													object:GetComponent(UE.UI.Text).fontSize = 48
												end
											end
										end
									end
								end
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
