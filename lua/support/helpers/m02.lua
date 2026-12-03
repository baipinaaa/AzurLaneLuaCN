slot0 = UnityEngine

flog = function(slot0, slot1)
	if slot0 and slot1 and pg.ConnectionMgr.GetInstance():isConnected() then
		pg.m02:sendNotification(GAME.SEND_CMD, {
			cmd = "log",
			arg1 = slot0,
			arg2 = slot1
		})
	end
end

throttle = function(slot0, slot1, slot2)
	slot3, slot4, slot5 = nil
	slot6 = 0

	slot7 = function()
		uv0 = uv1 and Time.unscaledTime or 0
		uv2 = nil
		uv3 = uv4(unpackEx(uv5))

		if not uv2 then
			uv5 = nil
		end
	end

	return function (...)
		slot0 = Time.unscaledTime

		if not uv0 and not uv1 then
			uv0 = slot0
		end

		uv3 = packEx(...)

		if uv2 - (slot0 - uv0) <= 0 or uv2 < slot1 then
			if uv4 then
				uv4:Stop()

				uv4 = nil
			end

			uv0 = slot0
			uv5 = uv6(unpackEx(uv3))

			if not uv4 then
				uv3 = nil
			end
		elseif not uv4 and uv1 then
			uv4 = Timer.New(uv7, slot1, 1)

			uv4:Start()
		end

		return uv5
	end
end

debounce = function(slot0, slot1, slot2)
	slot3, slot4, slot5, slot6, slot7 = nil

	slot7 = function()
		if Time.unscaledTime - uv0 < uv1 and slot0 > 0 then
			uv2 = Timer.New(uv3, uv1 - slot0, 1)

			uv2:Start()
		else
			uv2 = nil

			if not uv4 then
				uv5 = uv6(unpackEx(uv7))

				if not uv2 then
					uv7 = nil
				end
			else
				uv4 = false
			end
		end
	end

	return function (...)
		uv0 = packEx(...)
		uv1 = Time.unscaledTime
		slot0 = uv2 and not uv3

		if not uv3 then
			uv3 = Timer.New(uv4, uv5, 1)

			uv3:Start()
		end

		if slot0 then
			uv6 = uv7(unpackEx(uv0))
			uv0 = nil
		end

		return uv6
	end
end

createLog = function(slot0, slot1)
	if LOG and slot1 then
		return function (...)
			print(uv0 .. ": ", ...)
		end
	else
		print(slot0 .. ": log disabled")

		return function ()
		end
	end
end

getProxy = function(slot0)
	assert(pg.m02, "game is not started")

	return pg.m02:retrieveProxy(slot0.__cname)
end

LoadAndInstantiateAsync = function(slot0, slot1, slot2, slot3, slot4)
	slot5, slot6 = HXSet.autoHxShift(slot0 .. "/", slot1)
	slot5 = ResourceMgr.Inst

	slot5:getAssetAsync(slot5 .. slot6, "", uv0.Events.UnityAction_UnityEngine_Object(function (slot0)
		uv0(Instantiate(slot0))
	end), defaultValue(slot3, true), defaultValue(slot4, true))
end

LoadAndInstantiateSync = function(slot0, slot1, slot2, slot3)
	slot4, slot5 = HXSet.autoHxShift(slot0 .. "/", slot1)

	return Instantiate(ResourceMgr.Inst:getAssetSync(slot4 .. slot5, "", defaultValue(slot2, true), defaultValue(slot3, true)))
end

slot1 = {}

LoadSprite = function(slot0, slot1)
	return LoadAny(slot0, slot1, typeof(Sprite))
end

LoadSpriteAtlasAsync = function(slot0, slot1, slot2)
	LoadAnyAsync(slot0, slot1, typeof(Sprite), slot2)
end

LoadSpriteAsync = function(slot0, slot1)
	LoadSpriteAtlasAsync(slot0, "", slot1)
end

LoadAny = function(slot0, slot1, slot2)
	slot3, slot4 = HXSet.autoHxShiftPath(slot0, slot1)

	return AssetBundleHelper.LoadAsset(slot3, slot4, slot2, false, nil, true)
end

LoadAnyAsync = function(slot0, slot1, slot2, slot3)
	slot4, slot5 = HXSet.autoHxShiftPath(slot0, slot1)

	AssetBundleHelper.LoadAsset(slot4, slot5, slot2, true, slot3, true)
end

LoadImageSpriteAtlasAsync = function(slot0, slot1, slot2, slot3)
	slot4 = slot2:GetComponent(typeof(Image))
	slot4.enabled = false
	uv0[slot4] = slot0

	LoadSpriteAtlasAsync(slot0, slot1, function (slot0)
		if not IsNil(uv0) and uv1[uv0] == uv2 then
			uv1[uv0] = nil
			uv0.enabled = true
			uv0.sprite = slot0

			if uv3 then
				uv0:SetNativeSize()
			end
		end
	end)
end

LoadImageSpriteAsync = function(slot0, slot1, slot2)
	LoadImageSpriteAtlasAsync(slot0, nil, slot1, slot2)
end

GetSpriteFromAtlas = function(slot0, slot1)
	slot3, slot4 = HXSet.autoHxShiftPath(slot0, slot1)
	slot3 = PoolMgr.GetInstance()

	slot3:GetSprite(slot3, slot4, false, function (slot0)
		uv0 = slot0
	end)

	return nil
end

GetSpriteFromAtlasAsync = function(slot0, slot1, slot2)
	slot3, slot4 = HXSet.autoHxShiftPath(slot0, slot1)
	slot3 = PoolMgr.GetInstance()

	slot3:GetSprite(slot3, slot4, true, function (slot0)
		uv0(slot0)
	end)
end

GetImageSpriteFromAtlasAsync = function(slot0, slot1, slot2, slot3)
	slot0, slot1 = HXSet.autoHxShiftPath(slot0, slot1)
	slot4 = slot2:GetComponent(typeof(Image))
	slot4.enabled = false
	uv0[slot4] = slot0 .. slot1

	GetSpriteFromAtlasAsync(slot0, slot1, function (slot0)
		if not IsNil(uv0) and uv1[uv0] == uv2 .. uv3 then
			uv1[uv0] = nil
			uv0.enabled = true
			uv0.sprite = slot0

			if uv4 then
				uv0:SetNativeSize()
			end
		end
	end)
end

GetPrefabFromAtlasAsync = function(slot0, slot1, slot2)
	slot3 = pg.PoolMgr.GetInstance()
	uv0[slot1] = slot0

	slot3:GetPrefab(slot0, "", true, function (slot0)
		if IsNil(uv0) or uv1[uv0] ~= uv2 then
			uv3:ReturnPrefab(uv2, "", slot0)

			return
		elseif tf(uv0):Find(slot0.name) then
			uv3:ReturnPrefab(uv2, "", slot0)

			slot0 = tf(uv0):Find(slot0.name).gameObject
		else
			setParent(slot0, uv0)
		end

		uv1[uv0] = nil

		uv4(slot0)
	end)
end

SetAction = function(slot0, slot1, slot2)
	slot3 = GetComponent(slot0, "SkeletonGraphic").AnimationState

	slot3:SetAnimation(0, slot1, defaultValue(slot2, true))
	slot3:Update(Time.deltaTime)
end

SetActionCallback = function(slot0, slot1)
	GetOrAddComponent(slot0, typeof(SpineAnimUI)):SetActionCallBack(slot1)
end

emojiText = function(slot0, slot1)
	slot2 = GetComponent(slot0, "TextMesh")
	slot4 = Shader.Find("UI/Unlit/Transparent")
	slot6 = {
		GetComponent(slot0, "MeshRenderer").materials[0]
	}
	slot7 = {}
	slot8 = 0
	slot9 = {}
	slot10 = string.gsub(slot1, "#(%d+)#", function (slot0)
		if not uv0[slot0] then
			uv1 = uv1 + 1
			uv2["emoji" .. slot0] = Material.New(uv3)

			table.insert(uv4, mat)

			uv0[slot0] = uv1
			slot1 = uv1
		end

		return "<quad material=" .. uv1 .. " />"
	end)
	slot15 = false
	slot16 = nil
	slot11 = AssetBundleHelper.LoadManyAssets("emojis", underscore.keys(slot9), nil, slot15, slot16, true)

	for slot15, slot16 in pairs(slot9) do
		slot16.mainTexture = slot11[slot15]
	end

	slot2.text = slot10
	slot3.materials = slot6
end

setPaintingImg = function(slot0, slot1)
	setImageSprite(slot0, LoadSprite("painting/" .. slot1) or LoadSprite("painting/unknown"))
	resetAspectRatio(slot0)
end

setPaintingPrefab = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot6 = findTF(slot0, "fitter")

	assert(slot6, "请添加子物体fitter")
	removeAllChildren(slot6)

	slot7 = GetOrAddComponent(slot6, "PaintingScaler")
	slot7.FrameName = slot2 or ""
	slot7.Tween = 1
	slot8 = slot1

	if not slot3 and checkABExist("painting/" .. slot1 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot1, 0) ~= 0 then
		slot1 = slot1 .. "_n"
	end

	slot9 = PoolMgr.GetInstance()

	slot9:GetPainting(slot1, false, function (slot0)
		setParent(slot0, uv0, false)

		if not IsNil(findTF(slot0, "Touch")) then
			setActive(slot1, false)
		end

		if not IsNil(findTF(slot0, "hx")) then
			setActive(slot2, HXSet.isHx())
		end

		ShipExpressionHelper.SetExpression(uv0:GetChild(0), uv1)
		existCall(uv2)
	end)
	PaintingShiftTransform(slot6, slot2, slot4)
end

slot2 = {}

setPaintingPrefabAsync = function(slot0, slot1, slot2, slot3, slot4)
	slot5 = slot1

	if checkABExist("painting/" .. slot1 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot1, 0) ~= 0 then
		slot1 = slot1 .. "_n"
	end

	LoadPaintingPrefabAsync(slot0, slot5, slot1, slot2, slot3, slot4)
end

LoadPaintingPrefabAsync = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot6 = findTF(slot0, "fitter")

	assert(slot6, "请添加子物体fitter")
	removeAllChildren(slot6)

	slot7 = GetOrAddComponent(slot6, "PaintingScaler")
	slot7.FrameName = slot3 or ""
	slot7.Tween = 1
	uv0[slot0] = slot2

	PoolMgr.GetInstance():GetPainting(slot2, true, function (slot0)
		if IsNil(uv0) or uv1[uv0] ~= uv2 then
			PoolMgr.GetInstance():ReturnPainting(uv2, slot0)

			return
		else
			setParent(slot0, uv3, false)

			uv1[uv0] = nil

			ShipExpressionHelper.SetExpression(slot0, uv4)
		end

		if not IsNil(findTF(slot0, "Touch")) then
			setActive(slot1, false)
		end

		if not IsNil(findTF(slot0, "Drag")) then
			setActive(slot2, false)
		end

		if not IsNil(findTF(slot0, "hx")) then
			setActive(slot3, HXSet.isHx())
		end

		if uv5 then
			uv5(slot0)
		end
	end)
	PaintingShiftTransform(slot6, slot3, slot5)
end

slot3 = {
	pifu = "skin_card_shift",
	biandui = "formation_shift"
}

PaintingShiftTransform = function(slot0, slot1, slot2)
	slot3 = slot0.parent:GetComponent(typeof(RectTransform))

	if uv0[slot1] ~= nil and slot2 ~= nil and pg.ship_skin_newmainui_shift[slot2.skinID] then
		slot3.localEulerAngles = Vector3(0, 0, slot5[slot4][5] and slot6[5] or 0)

		return
	end

	slot3.localEulerAngles = Vector3(0, 0, 0)
end

retPaintingPrefab = function(slot0, slot1, slot2)
	if slot0 and slot1 then
		if findTF(slot0, "fitter") and slot3.childCount > 0 and not IsNil(slot3.GetChild(slot3, 0)) then
			if not IsNil(findTF(slot4, "Touch")) then
				eachChild(slot5, function (slot0)
					if not IsNil(slot0.GetComponent(slot0, typeof(Button))) then
						removeOnButton(slot0)
					end
				end)
			end

			if not slot2 then
				PoolMgr.GetInstance():ReturnPainting(string.gsub(slot4.name, "%(Clone%)", ""), slot4.gameObject)
			else
				PoolMgr.GetInstance():ReturnPaintingWithPrefix(string.gsub(slot4.name, "%(Clone%)", ""), slot4.gameObject, slot2)
			end
		end

		uv0[slot0] = nil
	end
end

checkPaintingPrefab = function(slot0, slot1, slot2, slot3, slot4)
	slot5 = findTF(slot0, "fitter")

	assert(slot5, "请添加子物体fitter")
	removeAllChildren(slot5)

	slot6 = GetOrAddComponent(slot5, "PaintingScaler")
	slot6.FrameName = slot2 or ""
	slot6.Tween = 1
	slot7 = slot4 or "painting/"
	slot8 = slot1

	if not slot3 and checkABExist(slot7 .. slot1 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot1, 0) ~= 0 then
		slot1 = slot1 .. "_n"
	end

	return slot5, slot1, slot8
end

onLoadedPaintingPrefab = function(slot0)
	slot1 = slot0.paintingTF
	slot3 = slot0.defaultPaintingName

	setParent(slot1, slot0.fitterTF, false)

	if not IsNil(findTF(slot1, "Touch")) then
		setActive(slot4, false)
	end

	if not IsNil(findTF(slot1, "hx")) then
		setActive(slot5, HXSet.isHx())
	end

	ShipExpressionHelper.SetExpression(slot2.GetChild(slot2, 0), slot3)
end

onLoadedPaintingPrefabAsync = function(slot0)
	slot1 = slot0.paintingTF
	slot2 = slot0.fitterTF
	slot4 = slot0.paintingName
	slot5 = slot0.defaultPaintingName
	slot6 = slot0.callback

	if IsNil(slot0.objectOrTransform) or uv0[slot3] ~= slot4 then
		PoolMgr.GetInstance():ReturnPainting(slot4, slot1)

		return
	else
		setParent(slot1, slot2, false)

		uv0[slot3] = nil

		ShipExpressionHelper.SetExpression(slot1, slot5)
	end

	if not IsNil(findTF(slot1, "Touch")) then
		setActive(slot7, false)
	end

	if not IsNil(findTF(slot1, "hx")) then
		setActive(slot8, HXSet.isHx())
	end

	if slot6 then
		slot6()
	end
end

setCommanderPaintingPrefab = function(slot0, slot1, slot2, slot3)
	slot4, slot5, slot6 = checkPaintingPrefab(slot0, slot1, slot2, slot3)
	slot7 = PoolMgr.GetInstance()

	slot7:GetPaintingWithPrefix(slot5, false, function (slot0)
		onLoadedPaintingPrefab({
			paintingTF = slot0,
			fitterTF = uv0,
			defaultPaintingName = uv1
		})
	end, "commanderpainting/")
end

setCommanderPaintingPrefabAsync = function(slot0, slot1, slot2, slot3, slot4)
	slot5, slot6, slot7 = checkPaintingPrefab(slot0, slot1, slot2, slot4)
	uv0[slot0] = slot6
	slot8 = PoolMgr.GetInstance()

	slot8:GetPaintingWithPrefix(slot6, true, function (slot0)
		onLoadedPaintingPrefabAsync({
			paintingTF = slot0,
			fitterTF = uv0,
			objectOrTransform = uv1,
			paintingName = uv2,
			defaultPaintingName = uv3,
			callback = uv4
		})
	end, "commanderpainting/")
end

retCommanderPaintingPrefab = function(slot0, slot1)
	retPaintingPrefab(slot0, slot1, "commanderpainting/")
end

setMetaPaintingPrefab = function(slot0, slot1, slot2, slot3)
	slot4, slot5, slot6 = checkPaintingPrefab(slot0, slot1, slot2, slot3)
	slot7 = PoolMgr.GetInstance()

	slot7:GetPaintingWithPrefix(slot5, false, function (slot0)
		onLoadedPaintingPrefab({
			paintingTF = slot0,
			fitterTF = uv0,
			defaultPaintingName = uv1
		})
	end, "metapainting/")
end

setMetaPaintingPrefabAsync = function(slot0, slot1, slot2, slot3, slot4)
	slot5, slot6, slot7 = checkPaintingPrefab(slot0, slot1, slot2, slot4)
	uv0[slot0] = slot6
	slot8 = PoolMgr.GetInstance()

	slot8:GetPaintingWithPrefix(slot6, true, function (slot0)
		onLoadedPaintingPrefabAsync({
			paintingTF = slot0,
			fitterTF = uv0,
			objectOrTransform = uv1,
			paintingName = uv2,
			defaultPaintingName = uv3,
			callback = uv4
		})
	end, "metapainting/")
end

retMetaPaintingPrefab = function(slot0, slot1)
	retPaintingPrefab(slot0, slot1, "metapainting/")
end

setGuildPaintingPrefab = function(slot0, slot1, slot2, slot3)
	slot4, slot5, slot6 = checkPaintingPrefab(slot0, slot1, slot2, slot3)
	slot7 = PoolMgr.GetInstance()

	slot7:GetPaintingWithPrefix(slot5, false, function (slot0)
		onLoadedPaintingPrefab({
			paintingTF = slot0,
			fitterTF = uv0,
			defaultPaintingName = uv1
		})
	end, "guildpainting/")
end

setGuildPaintingPrefabAsync = function(slot0, slot1, slot2, slot3, slot4)
	slot5, slot6, slot7 = checkPaintingPrefab(slot0, slot1, slot2, slot4)
	uv0[slot0] = slot6
	slot8 = PoolMgr.GetInstance()

	slot8:GetPaintingWithPrefix(slot6, true, function (slot0)
		onLoadedPaintingPrefabAsync({
			paintingTF = slot0,
			fitterTF = uv0,
			objectOrTransform = uv1,
			paintingName = uv2,
			defaultPaintingName = uv3,
			callback = uv4
		})
	end, "guildpainting/")
end

retGuildPaintingPrefab = function(slot0, slot1)
	retPaintingPrefab(slot0, slot1, "guildpainting/")
end

setShopPaintingPrefab = function(slot0, slot1, slot2, slot3)
	slot4, slot5, slot6 = checkPaintingPrefab(slot0, slot1, slot2, slot3)
	slot7 = PoolMgr.GetInstance()

	slot7:GetPaintingWithPrefix(slot5, false, function (slot0)
		slot1 = {
			paintingTF = slot0,
			fitterTF = uv0,
			defaultPaintingName = uv1
		}

		if not IsNil(findTF(slot0, "exchange_hx_ch" .. pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony())) then
			setActive(slot3, HXSet.isHx())
		end

		onLoadedPaintingPrefab(slot1)
	end, "shoppainting/")
end

retShopPaintingPrefab = function(slot0, slot1)
	retPaintingPrefab(slot0, slot1, "shoppainting/")
end

setBuildPaintingPrefabAsync = function(slot0, slot1, slot2, slot3, slot4)
	slot5, slot6, slot7 = checkPaintingPrefab(slot0, slot1, slot2, slot4)
	uv0[slot0] = slot6
	slot8 = PoolMgr.GetInstance()

	slot8:GetPaintingWithPrefix(slot6, true, function (slot0)
		onLoadedPaintingPrefabAsync({
			paintingTF = slot0,
			fitterTF = uv0,
			objectOrTransform = uv1,
			paintingName = uv2,
			defaultPaintingName = uv3,
			callback = uv4
		})
	end, "buildpainting/")
end

retBuildPaintingPrefab = function(slot0, slot1)
	retPaintingPrefab(slot0, slot1, "buildpainting/")
end

setColorCount = function(slot0, slot1, slot2)
	setText(slot0, string.format(slot1 < slot2 and "<color=" .. COLOR_RED .. ">%d</color>/%d" or "%d/%d", slot1, slot2))
end

customColorCount = function(slot0, slot1, slot2, slot3, slot4)
	slot0.text = _customColorCount(slot1, slot2, slot3, slot4)
end

_customColorCount = function(slot0, slot1, slot2, slot3)
	return string.format("<color=" .. (slot0 < slot1 and slot3 or slot2) .. ">%d</color>/%d" or "%d/%d", slot0, slot1)
end

setColorStr = function(slot0, slot1)
	return "<color=" .. slot1 .. ">" .. slot0 .. "</color>"
end

setSizeStr = function(slot0, slot1)
	slot2, slot3 = string.gsub(slot0, "[<]size=%d+[>]", "<size=" .. slot1 .. ">")

	if slot3 == 0 then
		slot2 = "<size=" .. slot1 .. ">" .. slot2 .. "</size>"
	end

	return slot2
end

getBgm = function(slot0, slot1)
	slot2 = pg.voice_bgm[slot0]

	if pg.CriMgr.GetInstance():IsDefaultBGM() then
		return slot2 and slot2.default_bgm or nil
	elseif slot2 then
		if slot2.special_bgm and type(slot2.special_bgm) == "table" and #slot2.special_bgm > 0 and _.all(slot2.special_bgm, function (slot0)
			return type(slot0) == "table" and #slot0 > 2 and type(slot0[2]) == "number"
		end) then
			slot3 = Clone(slot2.special_bgm)

			table.sort(slot3, function (slot0, slot1)
				return slot1[2] < slot0[2]
			end)
			_.each(slot3, function (slot0)
				if uv0 ~= "" then
					return
				end

				slot2 = slot0[3]

				switch(slot0[1], {
					function ()
						slot1 = uv0[2]

						if #uv0[1] == 1 then
							if slot0[1] ~= "always" then
								return
							end
						elseif not pg.TimeMgr.GetInstance():inTime(slot0) then
							return
						end

						_.each(slot1, function (slot0)
							if uv0 ~= "" then
								return
							end

							if #slot0 == 2 and pg.TimeMgr.GetInstance():inPeriod(slot0[1]) then
								uv0 = slot0[2]
							elseif #slot0 == 3 and pg.TimeMgr.GetInstance():inPeriod(slot0[1], slot0[2]) then
								uv0 = slot0[3]
							end
						end)
					end,
					function ()
						slot0 = false
						slot1 = ""

						_.each(uv0, function (slot0)
							if #slot0 ~= 2 or uv0 then
								return
							end

							if pg.NewStoryMgr.GetInstance():IsPlayed(slot0[1]) then
								uv1 = slot0[2]

								if uv1 ~= "" then
									uv2 = uv1
								else
									uv1 = uv2
								end
							else
								uv0 = true
							end
						end)
					end,
					function ()
						if not uv0 then
							return
						end

						_.each(uv1, function (slot0)
							if #slot0 == 2 and slot0[1] == uv0 then
								uv1 = slot0[2]

								return
							end
						end)
					end
				})
			end)

			return "" ~= "" and slot4 or slot2.bgm
		else
			return slot2 and slot2.bgm or nil
		end
	else
		return nil
	end
end

playStory = function(slot0, slot1)
	pg.NewStoryMgr.GetInstance():Play(slot0, slot1)
end

errorMessage = function(slot0)
	if ERROR_MESSAGE[slot0] == nil then
		slot1 = ERROR_MESSAGE[9999] .. ":" .. slot0
	end

	return slot1
end

errorTip = function(slot0, slot1, ...)
	slot3 = nil
	slot3 = (not pg.gametip[slot0 .. "_error"] or slot2.tip) and pg.gametip.common_error.tip

	if pg.gametip[slot0 .. "_error_" .. slot1] then
		return slot3 .. i18n(slot4, ...)
	elseif pg.gametip["common_error_" .. slot1] then
		return slot3 .. i18n(slot4, ...)
	else
		return slot3 .. slot1 .. ":" .. errorMessage(slot1)
	end
end

colorNumber = function(slot0, slot1)
	slot2 = "@COLOR_SCOPE"
	slot0 = string.gsub(string.gsub(slot0, "<color=#%x+>", function (slot0)
		table.insert(uv0, slot0)

		return uv1
	end), "%d+%.?%d*%%*", function (slot0)
		return "<color=" .. uv0 .. ">" .. slot0 .. "</color>"
	end)

	if #{} > 0 then
		slot4 = 0

		return string.gsub(slot0, slot2, function (slot0)
			uv0 = uv0 + 1

			return uv1[uv0]
		end)
	else
		return slot0
	end
end

getBounds = function(slot0)
	slot1 = LuaHelper.GetWorldCorners(rtf(slot0))
	slot2 = Bounds.New(slot1[0], Vector3.zero)

	slot2:Encapsulate(slot1[2])

	return slot2
end

slot4 = function(slot0, slot1)
	slot0.localScale = Vector3.one
	slot0.anchorMin = Vector2.zero
	slot0.anchorMax = Vector2.one
	slot0.offsetMin = Vector2(slot1[1], slot1[2])
	slot0.offsetMax = Vector2(-slot1[3], -slot1[4])
end

slot5 = {
	frame4_0 = {
		-8,
		-8.5,
		-8,
		-8
	},
	frame5_0 = {
		-8,
		-8.5,
		-8,
		-8
	},
	frame4_1 = {
		-8,
		-8.5,
		-8,
		-8
	},
	frame_design = {
		-16.5,
		-2.5,
		-3.5,
		-16.5
	},
	frame_skin = {
		-16.5,
		-2.5,
		-3.5,
		-16.5
	},
	frame_npc = {
		-4,
		-4,
		-4,
		-4
	},
	frame_store = {
		-17,
		-3,
		-3,
		-18
	},
	frame_prop = {
		-11,
		-12,
		-14,
		-14
	},
	frame_prop_meta = {
		-11,
		-12,
		-14,
		-14
	},
	frame_battle_ui = {
		-16,
		-3.4,
		-2.6,
		-31
	},
	other = {
		-2.5,
		-4.5,
		-3,
		-4.5
	},
	frame_dorm = {
		-16.5,
		-2.5,
		-3.5,
		-16.5
	}
}
slot6 = {
	["IconColorful(Clone)"] = 1,
	["Item_duang5(Clone)"] = 99,
	specialFrame = 2
}

setFrame = function(slot0, slot1, slot2)
	slot3, slot4 = unpack(string.split(tostring(slot1), "_"))

	if slot4 or tonumber(slot3) > 5 then
		slot2 = slot2 or "frame" .. slot1
	end

	GetImageSpriteFromAtlasAsync("weaponframes", "frame", slot0)
	setImageColor(slot0, slot2 and Color.white or Color.NewHex(ItemRarity.Rarity2FrameHexColor(slot3 and tonumber(slot3) or ItemRarity.Gray)))

	slot6 = findTF(slot0, "specialFrame")

	if slot2 then
		if slot6 then
			setActive(slot6, true)
		else
			removeAllChildren(cloneTplTo(slot0, slot0, "specialFrame"))
		end

		uv0(slot6, uv1[slot2] or uv1.other)
		GetImageSpriteFromAtlasAsync("weaponframes", slot2, slot6)
	elseif slot6 then
		setActive(slot6, false)
	end
end

slot7 = setmetatable({}, {
	__mode = "k"
})

setIconColorful = function(slot0, slot1, slot2, slot3)
	slot3 = slot3 or {
		[ItemRarity.SSR] = {
			name = "IconColorful",
			active = function (slot0, slot1)
				return not slot1.noIconColorful and slot0 == ItemRarity.SSR
			end
		}
	}
	uv0[slot4] = uv0[findTF(slot0, "icon_bg/frame")] or {}
	slot5 = uv0[slot4]

	for slot9, slot10 in pairs(slot3) do
		slot11 = slot10.name
		slot5[slot11] = slot10.active(slot1, slot2) and true or false

		if slot4:Find(slot11 .. "(Clone)") then
			setActive(slot13, slot12)
		elseif slot12 then
			LoadAndInstantiateAsync("ui", string.lower(slot11), function (slot0)
				if IsNil(uv0) or uv1:Find(uv2 .. "(Clone)") then
					Object.Destroy(slot0)
				else
					slot1 = uv3[slot0.name] or 999
					slot3 = 0

					for slot7 = #underscore.range(uv1.childCount):chain():map(function (slot0)
						return uv0:GetChild(slot0 - 1)
					end):map(function (slot0)
						return uv0[slot0.name] or 0
					end):value(), 1, -1 do
						if slot2[slot7] < slot1 then
							slot3 = slot7

							break
						end
					end

					setParent(slot0, uv1)
					tf(slot0):SetSiblingIndex(slot3)
					setActive(slot0, uv4[uv1] ~= nil and slot4[uv2] == true)
				end
			end)
		end
	end
end

setIconStars = function(slot0, slot1, slot2)
	slot3 = findTF(slot0, "icon_bg/startpl")

	if findTF(slot0, "icon_bg/stars") and slot3 then
		setActive(slot4, false)
		setActive(slot3, false)
	end

	if not slot4 or not slot1 then
		return
	end

	slot8 = slot4.childCount

	for slot8 = 1, math.max(slot2, slot8) do
		setActive(slot4.childCount < slot8 and cloneTplTo(slot3, slot4) or slot4:GetChild(slot8 - 1), slot8 <= slot2)
	end

	setActive(slot4, true)
end

slot8 = function(slot0, slot1)
	if not IsNil(findTF(slot0, "icon_bg/slv")) then
		setActive(slot2, slot1 > 0)
		setText(findTF(slot2, "Text"), slot1)
	end
end

setIconName = function(slot0, slot1, slot2)
	if not IsNil(findTF(slot0, "name")) then
		setText(slot3, slot1)
		setTextAlpha(slot3, (slot2.hideName or slot2.anonymous) and 0 or 1)
	end
end

setIconCount = function(slot0, slot1)
	if not IsNil(findTF(slot0, "icon_bg/count")) then
		setText(slot2, slot1 and (type(slot1) ~= "number" or slot1 > 0) and slot1 or "")
	end
end

updateEquipment = function(slot0, slot1, slot2)
	slot2 = slot2 or {}

	assert(slot1, "equipmentVo can not be nil.")

	slot3 = EquipmentRarity.Rarity2Print(slot1:getConfig("rarity"))

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot3, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot3)

	slot4 = findTF(slot0, "icon_bg/icon")

	uv0(slot4, {
		16,
		16,
		16,
		16
	})
	GetImageSpriteFromAtlasAsync("equips/" .. slot1:getConfig("icon"), "", slot4)
	setIconStars(slot0, true, slot1:getConfig("rarity"))
	uv1(slot0, slot1:getConfig("level") - 1)
	setIconName(slot0, slot1:getConfig("name"), slot2)
	setIconCount(slot0, slot1.count)
	setIconColorful(slot0, slot1:getConfig("rarity") - 1, slot2)
end

updateItem = function(slot0, slot1, slot2)
	slot2 = slot2 or {}

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. ItemRarity.Rarity2Print(slot1:getConfig("rarity")), findTF(slot0, "icon_bg"))

	slot4 = nil

	if slot1:getConfig("type") == 9 then
		slot4 = "frame_design"
	elseif slot1.getConfig(slot1, "type") == 100 then
		slot4 = "frame_dorm"
	elseif slot1.id == 44004 then
		slot4 = "frame8_1"
	elseif slot2.frame then
		slot4 = slot2.frame
	end

	setFrame(findTF(slot0, "icon_bg/frame"), slot3, slot4)

	slot5 = findTF(slot0, "icon_bg/icon")
	slot6 = slot1.icon or slot1:getConfig("icon")

	if slot1:getConfig("type") == Item.LOVE_LETTER_TYPE then
		assert(slot1.extra, "without extra data")

		slot6 = "SquareIcon/" .. ShipGroup.getDefaultSkin(slot1.extra).painting
	end

	GetImageSpriteFromAtlasAsync(slot6, "", slot5)
	setIconStars(slot0, false)
	setIconName(slot0, slot1.getName(slot1), slot2)
	setIconColorful(slot0, slot1.getConfig(slot1, "rarity"), slot2)
end

updateIslandUnlock = function(slot0, slot1)
	setIslandRarityFrame(slot0, slot1)
	setActive(findTF(slot0, "icon_bg/count_bg"), false)
	GetImageSpriteFromAtlasAsync("island/" .. slot1.getConfigTable(slot1).cmd_icon, "", findTF(slot0, "icon_bg/icon"))
	setIconName(slot0, "", {})
end

updateIslandInvitation = function(slot0, slot1)
	setIslandRarityFrame(slot0, slot1)
	setActive(findTF(slot0, "icon_bg/count_bg"), slot1.count > 0)
	setText(findTF(slot0, "icon_bg/count_bg/count"), slot1.count)
	GetImageSpriteFromAtlasAsync("island/" .. pg.island_item_data_template[pg.island_chara_template[slot1.id].invite_item].icon, "", findTF(slot0, "icon_bg/icon"))
	setIconName(slot0, "", {})
end

updateIslandItem = function(slot0, slot1)
	setIslandRarityFrame(slot0, slot1)
	setActive(findTF(slot0, "icon_bg/count_bg"), slot1.count > 0)
	setText(findTF(slot0, "icon_bg/count_bg/count"), slot1.count)
	GetImageSpriteFromAtlasAsync("island/" .. slot1:getConfigTable().icon, "", findTF(slot0, "icon_bg/icon"))
	setIconName(slot0, slot1:getConfigTable().name, {})
end

updateIslandFurniture = function(slot0, slot1)
	slot2 = slot1:getConfigTable().rarity

	setIslandRarityFrame(slot0, slot1)
	setActive(findTF(slot0, "icon_bg/count_bg"), slot1.count > 0)
	setText(findTF(slot0, "icon_bg/count_bg/count"), slot1.count)
	GetImageSpriteFromAtlasAsync("island/IslandFurnitureIcon/" .. slot1:getConfigTable().icon, "", findTF(slot0, "icon_bg/icon"))
	setIconName(slot0, slot1:getConfigTable().name, {})
end

updateDefaultIconTpl = function(slot0, slot1, slot2)
	slot2 = slot2 or {}
	slot4 = ItemRarity.Rarity2Print(slot1:getDropRarity())

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot4, slot0:Find("icon_bg"))
	setFrame(slot0:Find("icon_bg/frame"), slot4)

	slot5 = slot0:Find("icon_bg/icon")
	slot9 = slot1

	for slot9, slot10 in ipairs({
		slot1:getIcon(),
		slot1.getDefaultIcon(slot9)
	}) do
		if noEmptyStr(slot10) and checkABExist(slot10) then
			GetImageSpriteFromAtlasAsync(slot10, "", slot5)

			break
		end
	end

	setIconStars(slot0, false)
	setIconName(slot0, slot1.getName(slot1), slot2)
	setIconColorful(slot0, slot3, slot2)
end

updateIslandDefaultIconTpl = function(slot0, slot1, slot2)
	GetImageSpriteFromAtlasAsync(slot1:getIcon(), "", findTF(slot0, "icon_bg/icon"))
	setActive(findTF(slot0, "icon_bg/count_bg"), slot1.count > 0)
	setText(findTF(slot0, "icon_bg/count_bg/count"), slot1.count)
	setIconName(slot0, slot1:getName(), {})
	setIslandRarityFrame(slot0, slot1)
end

setIslandRarityFrame = function(slot0, slot1)
	GetImageSpriteFromAtlasAsync("island/islandframe", IslandItemRarity.Rarity2FrameName(slot1.getIslandRarity(slot1)), findTF(slot0, "icon_bg"))

	if not IsNil(findTF(slot0, "icon_bg/frame")) then
		GetImageSpriteFromAtlasAsync("island/islandframe", slot3, findTF(slot0, "icon_bg/frame"))
	end
end

getIslandSeasonPtInfo = function()
	slot1 = pg.island_item_data_template[pg.island_set.season_pt_show.key_value_int]

	return {
		name = slot1.name,
		icon = slot1.icon
	}
end

updateIslandSeasonPt = function(slot0, slot1)
	updateIslandItem(slot0, Drop.New({
		type = DROP_TYPE_ISLAND_ITEM,
		id = pg.island_set.season_pt_show.key_value_int,
		count = slot1.count
	}))
end

updateIslandCardDiy = function(slot0, slot1)
	GetImageSpriteFromAtlasAsync(slot1:getIcon(), "", findTF(slot0, "icon_bg/icon"))
	setActive(findTF(slot0, "icon_bg/count_bg"), slot1.count > 0)
	setText(findTF(slot0, "icon_bg/count_bg/count"), slot1.count)
	setIconName(slot0, slot1:getConfigTable().name, {})
	setIslandRarityFrame(slot0, slot1)
end

updateIslandSpeedupTicket = function(slot0, slot1)
	GetImageSpriteFromAtlasAsync("island/" .. slot1:getConfigTable().icon, "", findTF(slot0, "icon_bg/icon"))
	setActive(findTF(slot0, "icon_bg/count_bg"), slot1.count > 0)
	setText(findTF(slot0, "icon_bg/count_bg/count"), slot1.count)
	setIconName(slot0, slot1:getConfigTable().name, {})
	setIslandRarityFrame(slot0, slot1)
end

updateIslandSkin = function(slot0, slot1)
	GetImageSpriteFromAtlasAsync("island/IslandDressIcon/" .. slot1:getConfigTable().icon, "", findTF(slot0, "icon_bg/icon"))
	setActive(findTF(slot0, "icon_bg/count_bg"), slot1.count > 0)
	setText(findTF(slot0, "icon_bg/count_bg/count"), slot1.count)
	setIconName(slot0, slot1:getConfigTable().name, {})
	setIslandRarityFrame(slot0, slot1)
end

updateIslandDress = function(slot0, slot1)
	GetImageSpriteFromAtlasAsync("island/IslandDressIcon/" .. slot1:getConfigTable().icon, "", findTF(slot0, "icon_bg/icon"))
	setActive(findTF(slot0, "icon_bg/count_bg"), slot1.count > 0)
	setText(findTF(slot0, "icon_bg/count_bg/count"), slot1.count)
	setIconName(slot0, slot1:getConfigTable().name, {})
	setIslandRarityFrame(slot0, slot1)
end

updateIslandWatherCollect = function(slot0, slot1)
	setText(findTF(slot0, "icon_bg/count"), slot1.count)
	GetImageSpriteFromAtlasAsync("island/" .. slot1.getConfigTable(slot1).icon, "", findTF(slot0, "icon_bg/icon"))
	setIconName(slot0, slot1.getConfigTable(slot1).name, {})
	setIslandRarityFrame(slot0, slot1)
end

updateWorldItem = function(slot0, slot1, slot2)
	slot3 = ItemRarity.Rarity2Print(slot1:getConfig("rarity"))

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot3, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot3)
	GetImageSpriteFromAtlasAsync(slot1.icon or slot1:getConfig("icon"), "", findTF(slot0, "icon_bg/icon"))
	setIconStars(slot0, false)
	setIconName(slot0, slot1:getConfig("name"), slot2 or {})

	if slot1.id == 101 then
		originalPrint(" >>>>>>>>>> setting 101")
	end

	setIconColorful(slot0, slot1.getConfig(slot1, "rarity"), slot2)
end

updateWorldCollection = function(slot0, slot1, slot2)
	slot2 = slot2 or {}

	assert(slot1:getConfigTable(), "world_collection_file_template 和 world_collection_record_template 表中找不到配置: " .. slot1.id)

	slot4 = ItemRarity.Rarity2Print(slot1:getDropRarity())

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot4, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot4)
	GetImageSpriteFromAtlasAsync("props/" .. (WorldCollectionProxy.GetCollectionType(slot1.id) == WorldCollectionProxy.WorldCollectionType.FILE and "shoucangguangdie" or "shoucangjiaojuan"), "", findTF(slot0, "icon_bg/icon"))
	setIconStars(slot0, false)
	setIconName(slot0, slot1:getName(), slot2)
	setIconColorful(slot0, slot3, slot2)
end

updateWorldBuff = function(slot0, slot1, slot2)
	slot2 = slot2 or {}
	slot3 = pg.world_SLGbuff_data[slot1]

	assert(slot3, "找不到大世界buff配置: " .. slot1)

	slot4 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot4, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot4)
	GetImageSpriteFromAtlasAsync("world/buff/" .. slot3.icon, "", findTF(slot0, "icon_bg/icon"))

	if not IsNil(slot0:Find("icon_bg/stars")) then
		setActive(slot6, false)
	end

	if not IsNil(findTF(slot0, "name")) then
		setText(slot7, slot3.name)
	end

	if not IsNil(findTF(slot0, "icon_bg/count")) then
		SetActive(slot8, false)
	end
end

updateShip = function(slot0, slot1, slot2)
	slot3 = slot1:rarity2bgPrint()
	slot4 = slot1:getPainting()

	if (slot2 or {}).anonymous then
		slot3 = "1"
		slot4 = "unknown"
	end

	if slot2.unknown_small then
		slot4 = "unknown_small"
	end

	if findTF(slot0, "icon_bg/new") then
		if slot2.isSkin then
			setActive(slot5, not slot2.isTimeLimit and slot2.isNew)
		else
			setActive(slot5, slot1.virgin)
		end
	end

	if findTF(slot0, "icon_bg/timelimit") then
		setActive(slot6, slot2.isTimeLimit)
	end

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. (slot2.isSkin and "_skin" or slot3), findTF(slot0, "icon_bg"))

	slot8 = findTF(slot0, "icon_bg/frame")
	slot9 = nil

	if slot1.isNpc then
		slot9 = "frame_npc"
	elseif slot1.ShowPropose(slot1) then
		slot9 = "frame_prop"

		if slot1.isMetaShip(slot1) then
			slot9 = slot9 .. "_meta"
		end
	elseif slot2.isSkin then
		slot9 = "frame_skin"
	end

	setFrame(slot8, slot3, slot9)

	if slot2.gray then
		setGray(slot7, true, true)
	end

	GetImageSpriteFromAtlasAsync((slot2.Q and "QIcon/" or "SquareIcon/") .. slot4, "", findTF(slot0, "icon_bg/icon"))

	if findTF(slot0, "icon_bg/lv") then
		setActive(slot11, not slot1.isNpc)

		if not slot1.isNpc and findTF(slot11, "Text") and slot1.level then
			setText(slot12, slot1.level)
		end
	end

	if findTF(slot0, "ship_type") then
		setActive(slot12, true)
		setImageSprite(slot12, GetSpriteFromAtlas("shiptype", shipType2print(slot1.getShipType(slot1))))
	end

	if not IsNil(slot7.Find(slot7, "npc")) then
		if slot5 and go(slot5).activeSelf then
			setActive(slot13, false)
		else
			setActive(slot13, slot1.isActivityNpc(slot1))
		end
	end

	if slot0.Find(slot0, "group_locked") then
		setActive(slot14, not slot2.isSkin and not getProxy(CollectionProxy):getShipGroup(slot1.groupId))
	end

	setIconStars(slot0, slot2.initStar, slot1:getStar())
	setIconName(slot0, slot2.isSkin and slot1:GetSkinConfig().name or slot1:getName(), slot2)
	setIconColorful(slot0, slot2.isSkin and ItemRarity.Gold or slot1:getRarity() - 1, slot2)
end

updateCommander = function(slot0, slot1, slot2)
	slot4 = ItemRarity.Rarity2Print(slot1:getDropRarity())
	slot5 = slot1:getConfig("painting")

	if (slot2 or {}).anonymous then
		slot4 = 1
		slot5 = "unknown"
	end

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot4, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot4)

	if slot2.gray then
		setGray(slot6, true, true)
	end

	GetImageSpriteFromAtlasAsync("CommanderIcon/" .. slot5, "", findTF(slot0, "icon_bg/icon"))
	setIconStars(slot0, slot2.initStar, 0)
	setIconName(slot0, slot1.getName(slot1), slot2)
end

updateStrategy = function(slot0, slot1, slot2)
	slot2 = slot2 or {}
	slot3 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot3, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot3)
	GetImageSpriteFromAtlasAsync((slot1.isWorldBuff and "world/buff/" or "strategyicon/") .. slot1:getIcon(), "", findTF(slot0, "icon_bg/icon"))
	setIconStars(slot0, false)
	setIconName(slot0, slot1:getName(), slot2)
	setIconColorful(slot0, ItemRarity.Gray, slot2)
end

updateFurniture = function(slot0, slot1, slot2)
	slot2 = slot2 or {}
	slot3 = slot1:getDropRarity()
	slot4 = ItemRarity.Rarity2Print(slot3)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot4, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot4)
	GetImageSpriteFromAtlasAsync("furnitureicon/" .. slot1:getIcon(), "", findTF(slot0, "icon_bg/icon"))
	setIconStars(slot0, false)
	setIconName(slot0, slot1:getName(), slot2)
	setIconColorful(slot0, slot3, slot2)
end

updateSpWeapon = function(slot0, slot1, slot2)
	slot2 = slot2 or {}

	assert(slot1, "spWeaponVO can not be nil.")
	assert(isa(slot1, SpWeapon), "spWeaponVO is not Equipment.")

	slot3 = ItemRarity.Rarity2Print(slot1:GetRarity())

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot3, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot3)

	slot4 = findTF(slot0, "icon_bg/icon")

	uv0(slot4, {
		16,
		16,
		16,
		16
	})
	GetImageSpriteFromAtlasAsync(slot1:GetIconPath(), "", slot4)
	setIconStars(slot0, true, slot1:GetRarity())
	uv1(slot0, slot1:GetLevel() - 1)
	setIconName(slot0, slot1:GetName(), slot2)
	setIconCount(slot0, slot1.count)
	setIconColorful(slot0, slot1:GetRarity(), slot2)
end

UpdateSpWeaponSlot = function(slot0, slot1, slot2)
	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. ItemRarity.Rarity2Print(slot1:GetRarity()), findTF(slot0, "Icon/Mask/icon_bg"))

	slot4 = findTF(slot0, "Icon/Mask/icon_bg/icon")

	uv0(slot4, slot2 or {
		16,
		16,
		16,
		16
	})
	GetImageSpriteFromAtlasAsync(slot1:GetIconPath(), "", slot4)
	setActive(findTF(slot0, "Icon/LV"), slot1:GetLevel() - 1 > 0)
	setText(findTF(slot6, "Text"), slot5)
end

updateDorm3dIcon = function(slot0, slot1)
	GetImageSpriteFromAtlasAsync("weaponframes", "dorm3d_" .. ItemRarity.Rarity2Print(slot1.getDropRarityDorm(slot1)), slot0)
	GetImageSpriteFromAtlasAsync(slot1.getIcon(slot1), "", slot0.Find(slot0, "icon"))
	setText(slot0.Find(slot0, "count/Text"), "x" .. slot1.count)
	setText(slot0.Find(slot0, "name/Text"), slot1.getName(slot1))
end

setLoveLetterMedal = function(slot0, slot1, slot2)
	slot3 = nil

	seriesAsync({
		function (slot0)
			slot2 = uv0

			GetPrefabFromAtlasAsync(slot2:GetPrefabName(), uv1, function (slot0)
				uv0 = slot0.transform

				eachChild(uv1, function (slot0, slot1)
					if slot0.name ~= uv0.name then
						returnLoveLetterMedal(slot0)
					end
				end)
				uv2()
			end)
		end
	}, function ()
		GetImageSpriteFromAtlasAsync("SquareIcon/" .. uv0:GetPainting(), "", uv1:Find("mask/icon"))
		setText(uv1:Find("front/mark/Text"), uv0:GetDisplayLevelMark())
		setActive(uv1:Find("pick_up"), uv2 and uv2.showPickUp)
		setActive(uv1:Find("front/mark"), true)

		if uv2 and uv2.hideMark then
			setActive(uv1:Find("front/mark"), false)
		end
	end)
end

returnLoveLetterMedal = function(slot0)
	if IsNil(slot0) then
		return
	end

	pg.PoolMgr.GetInstance():ReturnPrefab("lovelettermedal/" .. string.lower(string.gsub(slot0.name, "%(Clone%)", "")), "", slot0.gameObject)
end

slot9 = nil

findCullAndClipWorldRect = function(slot0)
	if #slot0 == 0 then
		return false
	end

	slot1 = slot0[1].canvasRect

	for slot5 = 1, #slot0 do
		slot1 = rectIntersect(slot1, slot0[slot5].canvasRect)
	end

	if slot1.width <= 0 or slot1.height <= 0 then
		return false
	end

	uv0 = uv0 or GameObject.Find("UICamera/Canvas").transform
	slot2 = uv0:TransformPoint(Vector3(slot1.x, slot1.y, 0))
	slot3 = uv0:TransformPoint(Vector3(slot1.x + slot1.width, slot1.y + slot1.height, 0))

	return true, Vector4(slot2.x, slot2.y, slot3.x, slot3.y)
end

rectIntersect = function(slot0, slot1)
	slot4 = math.max(slot0.y, slot1.y)
	slot5 = math.min(slot0.y + slot0.height, slot1.y + slot1.height)

	if math.max(slot0.x, slot1.x) <= math.min(slot0.x + slot0.width, slot1.x + slot1.width) and slot4 <= slot5 then
		return uv0.Rect.New(slot2, slot4, slot3 - slot2, slot5 - slot4)
	end

	return uv0.Rect.New(0, 0, 0, 0)
end

getDropInfo = function(slot0)
	slot1 = {}

	for slot5, slot6 in ipairs(slot0) do
		slot7.count = Drop.Create(slot6).count or 1

		if slot7.type == DROP_TYPE_EMOJI then
			table.insert(slot1, slot7.getName(slot7))
		else
			table.insert(slot1, slot7.getName(slot7) .. "x" .. slot7.count)
		end
	end

	return table.concat(slot1, "、")
end

updateDrop = function(slot0, slot1, slot2)
	Drop.Change(slot1)

	slot2 = slot2 or {}
	slot4 = nil

	for slot8, slot9 in ipairs({
		{
			"icon_bg/slv"
		},
		{
			"icon_bg/frame/specialFrame"
		},
		{
			"ship_type",
			DROP_TYPE_SHIP
		},
		{
			"icon_bg/new",
			DROP_TYPE_SHIP
		},
		{
			"icon_bg/npc",
			DROP_TYPE_SHIP
		},
		{
			"group_locked",
			DROP_TYPE_SHIP
		}
	}) do
		slot4 = slot0.Find(slot0, slot9[1])

		if slot1.type ~= slot9[2] and not IsNil(slot4) then
			setActive(slot4, false)
		end
	end

	if not IsNil(slot0.Find(slot0, "icon_bg/frame")) then
		slot5 = slot0:Find("icon_bg/frame")
		slot5:GetComponent(typeof(Image)).enabled = true

		setIconColorful(slot0, slot1:getDropRarity(), slot2, {
			[ItemRarity.Gold] = {
				name = "Item_duang5",
				active = function (slot0, slot1)
					return slot1.fromAwardLayer and ItemRarity.Gold <= slot0
				end
			}
		})
		uv0(findTF(slot0, "icon_bg/icon"), {
			2,
			2,
			2,
			2
		})
	end

	slot1:UpdateDropTpl(slot0, slot2)
	setIconCount(slot0, slot2.count or slot1:getCount())
end

updateCustomDrop = function(slot0, slot1, slot2)
	Drop.Change(slot1)
	slot1:UpdateCustomDropTpl(slot0, slot2 or {})
end

updateBuff = function(slot0, slot1, slot2)
	slot2 = slot2 or {}
	slot3 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot3, findTF(slot0, "icon_bg"))

	slot4 = pg.benefit_buff_template[slot1]

	setFrame(findTF(slot0, "icon_bg/frame"), slot3)
	setText(findTF(slot0, "icon_bg/count"), 1)
	GetImageSpriteFromAtlasAsync(slot4.icon, "", findTF(slot0, "icon_bg/icon"))
	setIconStars(slot0, false)
	setIconName(slot0, slot4.name, slot2)
	setIconColorful(slot0, ItemRarity.Gold, slot2)
end

updateAttire = function(slot0, slot1, slot2, slot3)
	slot4 = 4

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot4, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot4)

	slot5 = findTF(slot0, "icon_bg/icon")
	slot6 = nil

	if slot1 == AttireConst.TYPE_CHAT_FRAME then
		slot6 = "ChatFrame4Display/" .. slot2.id
	elseif slot1 == AttireConst.TYPE_ICON_FRAME then
		slot6 = "IconFrame4Display/" .. slot2.id
	end

	GetImageSpriteFromAtlasAsync(slot6, "", slot5)
	setIconName(slot0, slot2.name, slot3)
	setIconStars(slot0, false)
end

updateAttireCombatUI = function(slot0, slot1, slot2, slot3)
	slot4 = slot2.rare

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot4, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot4, "frame_battle_ui")
	GetImageSpriteFromAtlasAsync("Props/" .. slot2.display_icon, "", findTF(slot0, "icon_bg/icon"))
	setIconName(slot0, slot2.name, slot3)
end

updateActivityMedal = function(slot0, slot1, slot2)
	slot3 = ItemRarity.Rarity2Print(slot1.rarity)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot3, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot3)
	GetImageSpriteFromAtlasAsync(slot1.icon, "", findTF(slot0, "icon_bg/icon"))
	setIconName(slot0, slot1.name, slot2)
end

updateCover = function(slot0, slot1, slot2)
	slot3 = slot1:getDropRarity()

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot3, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot3)
	GetImageSpriteFromAtlasAsync(slot1:getIcon(), "", findTF(slot0, "icon_bg/icon"))
	setIconName(slot0, slot1:getName(), slot2)
	setIconStars(slot0, false)
end

updateGallery = function(slot0, slot1, slot2)
	slot3 = slot1:getDropRarity()

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot3, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot3)
	GetImageSpriteFromAtlasAsync(GalleryConst.DROP_ICON_PATH, "", findTF(slot0, "icon_bg/icon"))
	setIconName(slot0, slot1:getName(), slot2)
	setIconStars(slot0, false)
end

updateEmoji = function(slot0, slot1, slot2)
	GetImageSpriteFromAtlasAsync("Props/" .. "icon_emoji", "", findTF(slot0, "icon_bg/icon"))

	slot5 = 4

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot5, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot5)
	setIconName(slot0, slot1.name, slot2)
end

updateEquipmentSkin = function(slot0, slot1, slot2)
	slot2 = slot2 or {}
	slot3 = EquipmentRarity.Rarity2Print(slot1.rarity)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. slot3, findTF(slot0, "icon_bg"))
	setFrame(findTF(slot0, "icon_bg/frame"), slot3, "frame_skin")
	GetImageSpriteFromAtlasAsync("equips/" .. slot1.icon, "", findTF(slot0, "icon_bg/icon"))
	setIconStars(slot0, false)
	setIconName(slot0, slot1.name, slot2)
	setIconCount(slot0, slot1.count)
	setIconColorful(slot0, slot1.rarity - 1, slot2)
end

NoPosMsgBox = function(slot0, slot1, slot2, slot3)
	slot4 = nil
	slot5 = {}

	if slot1 then
		table.insert(slot5, {
			text = "text_noPos_clear",
			atuoClose = true,
			onCallback = slot1
		})
	end

	if slot2 then
		table.insert(slot5, {
			text = "text_noPos_buy",
			atuoClose = true,
			onCallback = slot2
		})
	end

	if slot3 then
		table.insert(slot5, {
			text = "text_noPos_intensify",
			atuoClose = true,
			onCallback = slot3
		})
	end

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		hideYes = true,
		hideNo = true,
		content = slot0,
		custom = slot5
	})
end

openDestroyEquip = function()
	if pg.m02:hasMediator(EquipmentMediator.__cname) then
		if getProxy(ContextProxy):getCurrentContext():getContextByMediator(EquipmentMediator) and slot2.data.shipId then
			pg.m02:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot2
			})
		else
			pg.m02:sendNotification(EquipmentMediator.BATCHDESTROY_MODE)

			return
		end
	end

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EQUIPSCENE, {
		warp = StoreHouseConst.WARP_TO_WEAPON,
		mode = StoreHouseConst.DESTROY
	})
end

OpenSpWeaponPage = function()
	if pg.m02:hasMediator(EquipmentMediator.__cname) then
		if getProxy(ContextProxy):getCurrentContext():getContextByMediator(EquipmentMediator) and slot2.data.shipId then
			pg.m02:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot2
			})
		else
			pg.m02:sendNotification(EquipmentMediator.SWITCH_TO_SPWEAPON_PAGE)

			return
		end
	end

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EQUIPSCENE, {
		warp = StoreHouseConst.WARP_TO_WEAPON,
		mode = StoreHouseConst.SPWEAPON
	})
end

openDockyardClear = function()
	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
		blockLock = true,
		mode = DockyardScene.MODE_DESTROY,
		leftTopInfo = i18n("word_destroy"),
		selectedMax = getGameset("ship_select_limit")[1],
		onShip = ShipStatus.canDestroyShip,
		ignoredIds = pg.ShipFlagMgr.GetInstance():FilterShips({
			isActivityNpc = true
		})
	})
end

openDockyardIntensify = function()
	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
		mode = DockyardScene.MODE_OVERVIEW,
		onClick = function (slot0, slot1)
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
				page = 3,
				shipId = slot0.id,
				shipVOs = slot1
			})
		end
	})
end

GoShoppingMsgBox = function(slot0, slot1, slot2)
	if slot2 then
		slot3 = ""

		for slot7, slot8 in ipairs(slot2) do
			slot3 = slot3 .. i18n(slot8[1] == 59001 and "text_noRes_info_tip" or "text_noRes_info_tip2", Item.getConfigData(slot8[1]).name, slot8[2])

			if slot7 < #slot2 then
				slot3 = slot3 .. i18n("text_noRes_info_tip_link")
			end
		end

		if slot3 ~= "" then
			slot0 = slot0 .. "\n" .. i18n("text_noRes_tip", slot3)
		end
	end

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = slot0,
		onYes = function ()
			gotoChargeScene(uv0, uv1)
		end
	})
end

shoppingBatch = function(slot0, slot1, slot2, slot3, slot4)
	slot5 = ShopConst.GetShopConfig(slot0)

	assert(slot5, "shop_template中找不到商品id：" .. slot0)

	if math.floor(getProxy(PlayerProxy):getData()[id2res(slot5.resource_type)] / (slot1.price or slot5.resource_num)) <= 0 then
		slot10 = 1
	end

	if slot2 ~= nil and slot2 < slot10 then
		slot10 = slot2 or slot10
	end

	slot11 = true
	slot12 = 1

	if slot5 ~= nil and slot1.id then
		print(slot10 * slot5.num, "--", slot10)
		assert(Item.getConfigData(slot1.id), "item config should be existence")

		slot13 = Item.New({
			id = slot1.id
		}):getConfig("name")

		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			needCounter = true,
			type = MSGBOX_TYPE_SINGLE_ITEM,
			drop = {
				type = DROP_TYPE_ITEM,
				id = slot1.id
			},
			addNum = slot5.num,
			maxNum = slot10 * slot5.num,
			defaultNum = slot5.num,
			numUpdate = function (slot0, slot1)
				uv0 = math.floor(slot1 / uv1.num)

				if uv3 < uv0 * uv2 then
					setText(slot0, i18n(uv4, slot2, slot1, COLOR_RED, uv5))

					uv6 = false
				else
					setText(slot0, i18n(uv4, slot2, slot1, COLOR_GREEN, uv5))

					uv6 = true
				end
			end,
			onYes = function ()
				if uv0 then
					pg.m02:sendNotification(GAME.SHOPPING, {
						id = uv1,
						count = uv2
					})
				elseif uv3 then
					pg.TipsMgr.GetInstance():ShowTips(i18n(uv3))
					pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_OR_SKIN_FAILD)
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("main_playerInfoLayer_error_changeNameNoGem"))
				end
			end
		})
	end
end

shoppingBatchNewStyle = function(slot0, slot1, slot2, slot3, slot4)
	slot5 = ShopConst.GetShopConfig(slot0)

	assert(slot5, "shop_template中找不到商品id：" .. slot0)

	if math.floor(getProxy(PlayerProxy):getData()[id2res(slot5.resource_type)] / (slot1.price or slot5.resource_num)) <= 0 then
		slot10 = 1
	end

	if slot2 ~= nil and slot2 < slot10 then
		slot10 = slot2 or slot10
	end

	slot11 = true
	slot12 = 1

	if slot5 ~= nil and slot1.id then
		print(slot10 * slot5.num, "--", slot10)
		assert(Item.getConfigData(slot1.id), "item config should be existence")

		slot13 = Item.New({
			id = slot1.id
		}):getConfig("name")

		pg.NewStyleMsgboxMgr.GetInstance():Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_SHOPPING, {
			drop = Drop.New({
				count = 1,
				type = DROP_TYPE_ITEM,
				id = slot1.id
			}),
			price = slot9,
			addNum = slot5.num,
			maxNum = slot10 * slot5.num,
			defaultNum = slot5.num,
			numUpdate = function (slot0, slot1)
				uv0 = math.floor(slot1 / uv1.num)

				if uv3 < uv0 * uv2 then
					setTextInNewStyleBox(slot0, i18n(uv4, slot2, slot1, COLOR_RED, uv5))

					uv6 = false
				else
					setTextInNewStyleBox(slot0, i18n(uv4, slot2, slot1, "#238C40FF", uv5))

					uv6 = true
				end
			end,
			btnList = {
				{
					type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.shopping,
					name = i18n("word_buy"),
					func = function ()
						if uv0 then
							pg.m02:sendNotification(GAME.SHOPPING, {
								id = uv1,
								count = uv2
							})
						elseif uv3 then
							pg.TipsMgr.GetInstance():ShowTips(i18n(uv3))
						else
							pg.TipsMgr.GetInstance():ShowTips(i18n("main_playerInfoLayer_error_changeNameNoGem"))
						end
					end,
					sound = SFX_CONFIRM
				}
			}
		})
	end
end

gotoChargeScene = function(slot0, slot1)
	slot2 = getProxy(ContextProxy)

	if instanceof(getProxy(ContextProxy):getCurrentContext().mediator, NewShopMainMediator) then
		slot3.mediator:getViewComponent():switchSubViewByTogger(slot0)
	else
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
			wrap = slot0 or ChargeScene.TYPE_ITEM,
			noRes = slot1
		})
	end

	pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_OR_SKIN_FAILD)
end

clearDrop = function(slot0)
	clearImageSprite(findTF(slot0, "icon_bg"))
	clearImageSprite(findTF(slot0, "icon_bg/frame"))
	clearImageSprite(findTF(slot0, "icon_bg/icon"))

	if findTF(slot0, "icon_bg/icon/icon") then
		clearImageSprite(slot4)
	end
end

slot10 = {
	red = Color.New(1, 0.25, 0.25),
	blue = Color.New(0.11, 0.55, 0.64),
	yellow = Color.New(0.92, 0.52, 0)
}

updateSkill = function(slot0, slot1, slot2, slot3)
	slot4 = findTF(slot0, "skill")
	slot5 = findTF(slot0, "lock")
	slot6 = findTF(slot0, "unknown")

	if slot1 then
		setActive(slot4, true)
		setActive(slot6, false)
		setActive(slot5, not slot2)
		LoadImageSpriteAsync("skillicon/" .. slot1.icon, findTF(slot4, "icon"))
		setText(findTF(slot4, "name"), shortenString(getSkillName(slot1.id), slot3 or 8))
		setText(findTF(slot4, "level"), "LEVEL: " .. (slot2 and slot2.level or "??"))
		setTextColor(slot8, uv0[slot1.color or "blue"])
	else
		setActive(slot4, false)
		setActive(slot6, true)
		setActive(slot5, false)
	end
end

slot11 = true

onBackButton = function(slot0, slot1, slot2, slot3)
	slot4 = GetOrAddComponent(slot1, "UILongPressTrigger")

	assert(slot2, "callback should exist")

	slot4.longPressThreshold = defaultValue(slot3, 1)

	slot5 = function(slot0)
		return function ()
			if uv0 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(SOUND_BACK)
			end

			slot0, slot1 = uv1()

			if slot0 then
				uv2(slot1)
			end
		end
	end

	slot6 = slot4.onReleased

	pg.DelegateInfo.Add(slot0, slot6)
	slot6:RemoveAllListeners()
	slot6:AddListener(slot5(function (slot0)
		slot0:emit(BaseUI.ON_BACK)
	end))

	slot7 = slot4.onLongPressed

	pg.DelegateInfo.Add(slot0, slot7)
	slot7:RemoveAllListeners()
	slot7:AddListener(slot5(function (slot0)
		slot0:emit(BaseUI.ON_HOME)
	end))
end

GetZeroTime = function()
	return pg.TimeMgr.GetInstance():GetNextTime(0, 0, 0)
end

GetHalfHour = function()
	return pg.TimeMgr.GetInstance():GetNextTime(0, 0, 0, 1800)
end

GetNextHour = function(slot0)
	slot2, slot3 = pg.TimeMgr.GetInstance():parseTimeFrom(pg.TimeMgr.GetInstance():GetServerTime())

	return slot2 * 86400 + (slot3 + slot0) * 3600
end

GetPerceptualSize = function(slot0, slot1)
	slot2 = function(slot0)
		if not slot0 then
			return 0, 1
		elseif slot0 > 240 then
			return 4, 1
		elseif slot0 > 225 then
			return 3, 1
		elseif slot0 > 192 then
			return 2, 1
		elseif slot0 < 126 then
			return 1, uv0 or 0.5
		else
			return 1, 1
		end
	end

	if type(slot0) == "number" then
		return slot2(slot0)
	end

	slot3 = 1
	slot4 = 0
	slot5 = 0
	slot6 = #slot0

	while slot3 <= slot6 do
		slot8, slot9 = slot2(string.byte(slot0, slot3))
		slot3 = slot3 + slot8
		slot4 = slot4 + slot9
	end

	return slot4
end

shortenString = function(slot0, slot1, slot2)
	slot3 = 1
	slot4 = 0
	slot5 = 0
	slot6 = #slot0

	while slot3 <= slot6 do
		slot8, slot9 = GetPerceptualSize(string.byte(slot0, slot3), slot2)
		slot3 = slot3 + slot8

		if slot1 <= math.ceil(slot4 + slot9) then
			slot5 = slot3

			break
		end
	end

	if slot5 == 0 or slot6 < slot5 then
		return slot0
	end

	return string.sub(slot0, 1, slot5 - 1) .. ".."
end

shouldShortenString = function(slot0, slot1)
	slot2 = 1
	slot3 = 0
	slot4 = 0
	slot5 = #slot0

	while slot2 <= slot5 do
		slot7, slot8 = GetPerceptualSize(string.byte(slot0, slot2))
		slot2 = slot2 + slot7

		if slot1 <= math.ceil(slot3 + slot8) then
			slot4 = slot2

			break
		end
	end

	if slot4 == 0 or slot5 < slot4 then
		return false
	end

	return true
end

nameValidityCheck = function(slot0, slot1, slot2, slot3)
	slot4 = true
	slot5, slot6 = utf8_to_unicode(slot0)
	slot7 = filterEgyUnicode(filterSpecChars(slot0))
	slot8 = wordVer(slot0)

	if not checkSpaceValid(slot0) then
		pg.TipsMgr.GetInstance():ShowTips(i18n(slot3[1]))

		slot4 = false
	elseif slot8 > 0 or slot7 ~= slot0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(slot3[4]))

		slot4 = false
	elseif slot6 < slot1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(slot3[2]))

		slot4 = false
	elseif slot2 < slot6 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(slot3[3]))

		slot4 = false
	end

	return slot4
end

checkSpaceValid = function(slot0)
	if PLATFORM_CODE == PLATFORM_US then
		return true
	end

	return slot0 == string.gsub(string.gsub(slot0, " ", ""), "　", "")
end

filterSpecChars = function(slot0)
	slot1 = {}
	slot2 = 0
	slot3 = 0
	slot4 = 0
	slot5 = 1

	while slot5 <= #slot0 do
		if not string.byte(slot0, slot5) then
			break
		end

		if slot6 >= 48 and slot6 <= 57 or slot6 >= 65 and slot6 <= 90 or slot6 == 95 or slot6 >= 97 and slot6 <= 122 then
			table.insert(slot1, string.char(slot6))
		elseif slot6 >= 228 and slot6 <= 233 then
			slot8 = string.byte(slot0, slot5 + 2)

			if string.byte(slot0, slot5 + 1) and slot8 and slot7 >= 128 and slot7 <= 191 and slot8 >= 128 and slot8 <= 191 then
				slot5 = slot5 + 2

				table.insert(slot1, string.char(slot6, slot7, slot8))

				slot2 = slot2 + 1
			end
		elseif slot6 == 45 or slot6 == 40 or slot6 == 41 then
			table.insert(slot1, string.char(slot6))
		elseif slot6 == 194 then
			if string.byte(slot0, slot5 + 1) == 183 then
				slot5 = slot5 + 1

				table.insert(slot1, string.char(slot6, slot7))

				slot2 = slot2 + 1
			end
		elseif slot6 == 239 then
			slot8 = string.byte(slot0, slot5 + 2)

			if string.byte(slot0, slot5 + 1) == 188 and (slot8 == 136 or slot8 == 137) then
				slot5 = slot5 + 2

				table.insert(slot1, string.char(slot6, slot7, slot8))

				slot2 = slot2 + 1
			end
		elseif slot6 == 206 or slot6 == 207 then
			slot7 = string.byte(slot0, slot5 + 1)

			if slot6 == 206 and slot7 >= 177 or slot6 == 207 and slot7 <= 134 then
				slot5 = slot5 + 1

				table.insert(slot1, string.char(slot6, slot7))

				slot2 = slot2 + 1
			end
		elseif slot6 == 227 and PLATFORM_CODE == PLATFORM_JP then
			slot8 = string.byte(slot0, slot5 + 2)

			if string.byte(slot0, slot5 + 1) and slot8 and slot7 > 128 and slot7 <= 191 and slot8 >= 128 and slot8 <= 191 then
				slot5 = slot5 + 2

				table.insert(slot1, string.char(slot6, slot7, slot8))

				slot3 = slot3 + 1
			end
		elseif slot6 >= 224 and PLATFORM_CODE == PLATFORM_KR then
			slot8 = string.byte(slot0, slot5 + 2)

			if string.byte(slot0, slot5 + 1) and slot8 and slot7 >= 128 and slot7 <= 191 and slot8 >= 128 and slot8 <= 191 then
				slot5 = slot5 + 2

				table.insert(slot1, string.char(slot6, slot7, slot8))

				slot4 = slot4 + 1
			end
		elseif PLATFORM_CODE == PLATFORM_US then
			if slot5 ~= 1 and slot6 == 32 and string.byte(slot0, slot5 + 1) ~= 32 then
				table.insert(slot1, string.char(slot6))
			end

			if slot6 >= 192 and slot6 <= 223 then
				slot7 = string.byte(slot0, slot5 + 1)
				slot5 = slot5 + 1

				if slot6 == 194 and slot7 and slot7 >= 128 then
					table.insert(slot1, string.char(slot6, slot7))
				elseif slot6 == 195 and slot7 and slot7 <= 191 then
					table.insert(slot1, string.char(slot6, slot7))
				end
			end
		end

		slot5 = slot5 + 1
	end

	return table.concat(slot1), slot2 + slot3 + slot4
end

filterEgyUnicode = function(slot0)
	return string.gsub(string.gsub(slot0, "\\xf0\\x93[\\x80-\\x8f][\\x80-\\xbf]", ""), "\\xf0\\x93\\x90[\\x80-\\xaf]", "")
end

shiftPanel = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8)
	slot3 = slot3 or 0.2

	if slot5 then
		LeanTween.cancel(go(slot0))
	end

	slot9 = rtf(slot0)

	LeanTween.move(slot9, Vector3(slot1 or slot9.anchoredPosition.x, slot2 or slot9.anchoredPosition.y, 0), slot3):setEase(slot7 or LeanTweenType.easeInOutSine)

	if slot4 then
		slot10.setDelay(slot10, slot4)
	end

	if slot6 then
		GetOrAddComponent(slot0, "CanvasGroup").blocksRaycasts = false
	end

	slot10.setOnComplete(slot10, System.Action(function ()
		if uv0 then
			uv0()
		end

		if uv1 then
			GetOrAddComponent(uv2, "CanvasGroup").blocksRaycasts = true
		end
	end))

	return slot10
end

TweenValue = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7)
	slot8 = LeanTween.value(go(slot0), slot1, slot2, slot3):setOnUpdate(System.Action_float(function (slot0)
		if uv0 then
			uv0(slot0)
		end
	end)):setOnComplete(System.Action(function ()
		if uv0 then
			uv0()
		end
	end)):setDelay(slot4 or 0)

	if slot7 and slot7 > 0 then
		slot8.setRepeat(slot8, slot7)
	end

	return slot8
end

rotateAni = function(slot0, slot1, slot2)
	return LeanTween.rotate(rtf(slot0), 360 * slot1, slot2):setLoopClamp()
end

blinkAni = function(slot0, slot1, slot2, slot3)
	return LeanTween.alpha(rtf(slot0), slot3 or 0, slot1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(slot2 or 0)
end

scaleAni = function(slot0, slot1, slot2, slot3)
	return LeanTween.scale(rtf(slot0), slot3 or 0, slot1):setLoopPingPong(slot2 or 0)
end

floatAni = function(slot0, slot1, slot2, slot3)
	return LeanTween.moveY(rtf(slot0), slot0.localPosition.y + slot1, slot2):setLoopPingPong(slot3 or 0)
end

slot12 = tostring

tostring = function(slot0)
	if slot0 == nil then
		return "nil"
	end

	if uv0(slot0) == nil then
		if type(slot0) == "table" then
			return "{}"
		end

		return " ~nil"
	end

	return slot1
end

wordVer = function(slot0, slot1)
	if slot0.match(slot0, ChatConst.EmojiCodeMatch) then
		return 0, slot0
	end

	slot1 = slot1 or {}

	if #filterEgyUnicode(slot0) ~= #slot0 then
		if slot1.isReplace then
			slot0 = slot2
		else
			return 1
		end
	end

	slot4 = pg.word_template
	slot5 = pg.word_legal_template
	slot1.isReplace = slot1.isReplace or false
	slot1.replaceWord = slot1.replaceWord or "*"
	slot6 = #wordSplit(slot0)
	slot7 = 1
	slot8 = ""
	slot9 = 0

	while slot7 <= slot6 do
		slot10, slot11, slot12 = wordLegalMatch(slot3, slot5, slot7)

		if slot10 then
			slot7 = slot11
			slot8 = slot8 .. slot12
		else
			slot13, slot14, slot15 = wordVerMatch(slot3, slot4, slot1, slot7, "", false, slot7, "")

			if slot13 then
				slot7 = slot14
				slot9 = slot9 + 1

				if slot1.isReplace then
					slot8 = slot8 .. slot15
				end
			else
				if slot1.isReplace then
					slot8 = slot8 .. slot3[slot7]
				end

				slot7 = slot7 + 1
			end
		end
	end

	if slot1.isReplace then
		return slot9, slot8
	else
		return slot9
	end
end

wordLegalMatch = function(slot0, slot1, slot2, slot3, slot4)
	if slot2 > #slot0 then
		return slot3, slot2, slot4
	end

	slot6 = slot1[slot0[slot2]]

	if slot4 == nil then
		slot4 = ""
	end

	if slot6 then
		if slot6.this then
			return wordLegalMatch(slot0, slot6, slot2 + 1, true, slot4 .. slot5)
		else
			return wordLegalMatch(slot0, slot6, slot2 + 1, false, slot4 .. slot5)
		end
	else
		return slot3, slot2, slot4
	end
end

slot13 = string.byte("a")
slot14 = string.byte("z")
slot15 = string.byte("A")
slot16 = string.byte("Z")

slot17 = function(slot0)
	if not slot0 then
		return slot0
	end

	if string.byte(slot0) > 128 then
		return
	end

	if uv0 <= slot1 and slot1 <= uv1 then
		return string.char(slot1 - 32)
	elseif uv2 <= slot1 and slot1 <= uv3 then
		return string.char(slot1 + 32)
	else
		return slot0
	end
end

wordVerMatch = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7)
	if slot3 > #slot0 then
		return slot5, slot6, slot7
	end

	if slot1[slot0[slot3]] then
		slot10, slot11, slot12 = wordVerMatch(slot0, slot9, slot2, slot3 + 1, slot2.isReplace and slot4 .. slot2.replaceWord or slot4, slot9.this or slot5, slot9.this and slot3 + 1 or slot6, slot9.this and (slot2.isReplace and slot4 .. slot2.replaceWord or slot4) or slot7)

		if slot10 then
			return slot10, slot11, slot12
		end
	end

	slot10 = uv0(slot8)
	slot9 = slot1[slot10]

	if slot10 ~= slot8 and slot9 then
		slot11, slot12, slot13 = wordVerMatch(slot0, slot9, slot2, slot3 + 1, slot2.isReplace and slot4 .. slot2.replaceWord or slot4, slot9.this or slot5, slot9.this and slot3 + 1 or slot6, slot9.this and (slot2.isReplace and slot4 .. slot2.replaceWord or slot4) or slot7)

		if slot11 then
			return slot11, slot12, slot13
		end
	end

	return slot5, slot6, slot7
end

wordSplit = function(slot0)
	slot1 = {}

	for slot5 in slot0.gmatch(slot0, "[-\\xc2-\\xf4][\\x80-\\xbf]*") do
		slot1[#slot1 + 1] = slot5
	end

	return slot1
end

contentWrap = function(slot0, slot1, slot2)
	return #LuaHelper.WrapContent(slot0, slot1, slot2) ~= #slot0, slot3
end

cancelRich = function(slot0)
	slot1 = nil

	for slot5 = 1, 20 do
		slot0, slot7 = string.gsub(slot0, "<([^>]*)>", "%1")

		if slot7 <= 0 then
			break
		end
	end

	return slot0
end

cancelColorRich = function(slot0)
	slot1 = nil

	for slot5 = 1, 20 do
		slot0, slot7 = string.gsub(slot0, "<color=#[a-zA-Z0-9]+>(.-)</color>", "%1")

		if slot7 <= 0 then
			break
		end
	end

	return slot0
end

getSkillConfig = function(slot0)
	if not pg.buffCfg["buff_" .. slot0] then
		return
	end

	slot2 = Clone(slot1)
	slot2.name = getSkillName(slot0)
	slot2.desc = HXSet.hxLan(slot2.desc)
	slot2.desc_get = HXSet.hxLan(slot2.desc_get)

	_.each(slot2, function (slot0)
		slot0.desc = HXSet.hxLan(slot0.desc)
	end)

	return slot2
end

getSkillName = function(slot0)
	if pg.skill_data_template[slot0] or pg.skill_data_display[slot0] then
		return HXSet.hxLan(slot1.name)
	else
		return ""
	end
end

getSkillDescGet = function(slot0, slot1)
	if not (slot1 and pg.skill_world_display[slot0] and setmetatable({}, {
		__index = function (slot0, slot1)
			return pg.skill_world_display[uv0][slot1] or pg.skill_data_template[uv0][slot1]
		end
	}) or pg.skill_data_template[slot0]) then
		return ""
	end

	slot3 = slot2.desc_get ~= "" and slot2.desc_get or slot2.desc

	for slot7, slot8 in pairs(slot2.desc_get_add) do
		slot9 = setColorStr(slot8[1], COLOR_GREEN)

		if slot8[2] then
			slot9 = slot9 .. specialGSub(i18n("word_skill_desc_get"), "$1", setColorStr(slot8[2], COLOR_GREEN))
		end

		slot3 = specialGSub(slot3, "$" .. slot7, slot9)
	end

	return HXSet.hxLan(slot3)
end

getSkillDescLearn = function(slot0, slot1, slot2)
	if not (slot2 and pg.skill_world_display[slot0] and setmetatable({}, {
		__index = function (slot0, slot1)
			return pg.skill_world_display[uv0][slot1] or pg.skill_data_template[uv0][slot1]
		end
	}) or pg.skill_data_template[slot0]) then
		return ""
	end

	slot4 = slot3.desc

	if not slot3.desc_add then
		return HXSet.hxLan(slot4)
	end

	for slot8, slot9 in pairs(slot3.desc_add) do
		slot10 = slot9[slot1][1]

		if slot9[slot1][2] then
			slot10 = slot10 .. specialGSub(i18n("word_skill_desc_learn"), "$1", slot9[slot1][2])
		end

		slot4 = specialGSub(slot4, "$" .. slot8, setColorStr(slot10, COLOR_YELLOW))
	end

	return HXSet.hxLan(slot4)
end

getSkillDesc = function(slot0, slot1, slot2)
	if not (slot2 and pg.skill_world_display[slot0] and setmetatable({}, {
		__index = function (slot0, slot1)
			return pg.skill_world_display[uv0][slot1] or pg.skill_data_template[uv0][slot1]
		end
	}) or pg.skill_data_template[slot0]) then
		return ""
	end

	slot4 = slot3.desc

	if not slot3.desc_add then
		return HXSet.hxLan(slot4)
	end

	for slot8, slot9 in pairs(slot3.desc_add) do
		slot4 = specialGSub(slot4, "$" .. slot8, setColorStr(slot9[slot1][1], COLOR_GREEN))
	end

	return HXSet.hxLan(slot4)
end

specialGSub = function(slot0, slot1, slot2)
	return string.gsub(string.gsub(string.gsub(string.gsub(slot0, "<color=#", "<color=NNN"), "#", ""), slot1, string.gsub(slot2, "%%", "%%%%")), "<color=NNN", "<color=#")
end

topAnimation = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot6 = {}
	slot4 = slot4 or 0.27
	slot7 = 0.05

	if slot0 then
		slot8 = slot0.transform.localPosition.x

		setAnchoredPosition(slot0, {
			x = slot8 - 500
		})
		shiftPanel(slot0, slot8, nil, 0.05, slot4, true, true)
		setActive(slot0, true)
	end

	setActive(slot1, false)
	setActive(slot2, false)
	setActive(slot3, false)

	for slot11 = 1, 3 do
		table.insert(slot6, LeanTween.delayedCall(slot4 + 0.13 + slot7 * slot11, System.Action(function ()
			if uv0 then
				setActive(uv0, not uv0.gameObject.activeSelf)
			end
		end)).uniqueId)
		table.insert(slot6, LeanTween.delayedCall(slot4 + 0.02 + slot7 * slot11, System.Action(function ()
			if uv0 then
				setActive(uv0, not go(uv0).activeSelf)
			end

			if uv0 then
				setActive(uv1, not go(uv1).activeSelf)
			end
		end)).uniqueId)
	end

	if slot5 then
		table.insert(slot6, LeanTween.delayedCall(slot4 + 0.13 + slot7 * 3 + 0.1, System.Action(function ()
			uv0()
		end)).uniqueId)
	end

	return slot6
end

cancelTweens = function(slot0)
	assert(slot0, "must provide cancel targets, LeanTween.cancelAll is not allow")

	for slot4, slot5 in ipairs(slot0) do
		if slot5 then
			LeanTween.cancel(slot5)
		end
	end
end

getOfflineTimeStamp = function(slot0)
	slot3 = ""

	return (pg.TimeMgr.GetInstance():GetServerTime() - slot0 > 59 or i18n("just_now")) and (slot2 > 3599 or i18n("several_minutes_before", math.floor(slot2 / 60))) and (slot2 > 86399 or i18n("several_hours_before", math.floor(slot2 / 3600))) and i18n("several_days_before", math.floor(slot2 / 86400))
end

PaintCameraAdjustOn = false

cameraPaintViewAdjust = function(slot0)
	if PaintCameraAdjustOn ~= slot0 then
		slot1 = GameObject.Find("UICamera/Canvas"):GetComponent(typeof(CanvasScaler))

		if slot0 then
			slot1.screenMatchMode = CanvasScaler.ScreenMatchMode.MatchWidthOrHeight
			slot1.matchWidthOrHeight = 1
		else
			slot1.screenMatchMode = CanvasScaler.ScreenMatchMode.Expand
		end

		pg.CameraFixMgr.GetInstance():BlockCameraRatioControll(slot0)

		PaintCameraAdjustOn = slot0
	end
end

ManhattonDist = function(slot0, slot1)
	return math.abs(slot0.row - slot1.row) + math.abs(slot0.column - slot1.column)
end

checkFirstHelpShow = function(slot0)
	if not getProxy(SettingsProxy):checkReadHelp(slot0) then
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[slot0].tip
		})
		slot1:recordReadHelp(slot0)
	end
end

preOrientation = nil
preNotchFitterEnabled = false

openPortrait = function(slot0)
	preOrientation = Input.deviceOrientation:ToString()

	originalPrint("Begining Orientation:" .. preOrientation)

	Screen.autorotateToPortrait = true
	Screen.autorotateToPortraitUpsideDown = true

	cameraPaintViewAdjust(true)
end

closePortrait = function(slot0)
	Screen.autorotateToPortrait = false
	Screen.autorotateToPortraitUpsideDown = false

	originalPrint("Closing Orientation:" .. preOrientation)

	Screen.orientation = ScreenOrientation.LandscapeLeft
	slot1 = Timer.New(function ()
		Screen.orientation = ScreenOrientation.AutoRotation
	end, 0.2, 1):Start()

	cameraPaintViewAdjust(false)
end

comma_value = function(slot0)
	slot1 = slot0
	slot2 = 0

	while true do
		slot1, slot4 = string.gsub(slot1, "^(-?%d+)(%d%d%d)", "%1,%2")

		if slot4 == 0 then
			break
		end
	end

	return slot1
end

slot18 = 0.2

SwitchPanel = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot3 = defaultValue(slot3, uv0)

	if slot5 then
		LeanTween.cancel(go(slot0))
	end

	slot6 = Vector3.New(tf(slot0).localPosition.x, tf(slot0).localPosition.y, tf(slot0).localPosition.z)

	if slot1 then
		slot6.x = slot1
	end

	if slot2 then
		slot6.y = slot2
	end

	slot7 = LeanTween.move(rtf(slot0), slot6, slot3):setEase(LeanTweenType.easeInOutSine)

	if slot4 then
		slot7.setDelay(slot7, slot4)
	end

	return slot7
end

updateActivityTaskStatus = function(slot0)
	if IslandTaskActhelper.IsIslandTaskAct(slot0) then
		return
	end

	slot1 = slot0.getConfig(slot0, "config_id")
	slot2, slot3 = getActivityTask(slot0, true)

	if not slot3 then
		pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = slot0.id
		})

		return true
	end

	return false
end

updateCrusingActivityTask = function(slot0)
	slot1 = getProxy(TaskProxy)
	slot2 = slot0:getNDay()
	slot3 = pg.TimeMgr.GetInstance():GetServerOverWeek(slot0:getStartTime())
	slot7 = "config_data"

	for slot7, slot8 in ipairs(slot0:getConfig(slot7)) do
		if pg.battlepass_task_group[slot8] and slot9.group_mask <= slot3 then
			if underscore.any(underscore.flatten(slot9.task_group), function (slot0)
				return uv0:getTaskVO(slot0) == nil
			end) then
				pg.m02:sendNotification(GAME.CRUSING_CMD, {
					cmd = 1,
					activity_id = slot0.id
				})

				return true
			end
		elseif not slot9 then
			warning("battlepass_task_group表中不存在 id = " .. slot8)
		end
	end

	return false
end

updateCrusingHei5ActivityTask = function(slot0)
	slot1 = getProxy(TaskProxy)
	slot2 = slot0:getNDay()
	slot3 = pg.TimeMgr.GetInstance():GetServerOverWeek(slot0:getStartTime())
	slot7 = "config_data"

	for slot7, slot8 in ipairs(slot0:getConfig(slot7)) do
		if pg.black_friday_battlepass_task_group[slot8] and slot9.group_mask <= slot3 then
			if underscore.any(underscore.flatten(slot9.task_group), function (slot0)
				return uv0:getTaskVO(slot0) == nil
			end) then
				pg.m02:sendNotification(GAME.CRUSING_CMD_HEI5, {
					cmd = 1,
					activity_id = slot0.id
				})

				return true
			end
		elseif not slot9 then
			warning("black_friday_battlepass_task_group表中不存在 id = " .. slot8)
		end
	end

	return false
end

setShipCardFrame = function(slot0, slot1, slot2)
	slot0.localScale = Vector3.one
	slot0.anchorMin = Vector2.zero
	slot0.anchorMax = Vector2.one
	slot3 = slot2 or slot1

	GetImageSpriteFromAtlasAsync("shipframe", slot3, slot0)

	if pg.frame_resource[slot3] then
		slot4 = slot4.param
		slot0.offsetMin = Vector2(slot4[1], slot4[2])
		slot0.offsetMax = Vector2(slot4[3], slot4[4])
	else
		slot0.offsetMin = Vector2.zero
		slot0.offsetMax = Vector2.zero
	end
end

setRectShipCardFrame = function(slot0, slot1, slot2)
	slot0.localScale = Vector3.one
	slot0.anchorMin = Vector2.zero
	slot0.anchorMax = Vector2.one

	setImageSprite(slot0, GetSpriteFromAtlas("shipframeb", "b" .. (slot2 or slot1)))

	if pg.frame_resource["b" .. (slot2 or slot1)] then
		slot4 = slot4.param
		slot0.offsetMin = Vector2(slot4[1], slot4[2])
		slot0.offsetMax = Vector2(slot4[3], slot4[4])
	else
		slot0.offsetMin = Vector2.zero
		slot0.offsetMax = Vector2.zero
	end
end

setFrameEffect = function(slot0, slot1)
	if slot1 then
		slot2 = slot1 .. "(Clone)"

		eachChild(slot0, function (slot0)
			setActive(slot0, slot0.name == uv0)

			uv1 = uv1 or slot0.name == uv0
		end)

		if not false then
			LoadAndInstantiateAsync("effect", slot1, function (slot0)
				if IsNil(uv0) or findTF(uv0, uv1) then
					Object.Destroy(slot0)
				else
					setParent(slot0, uv0)
					setActive(slot0, true)
				end
			end)
		end
	end

	setActive(slot0, slot1)
end

setProposeMarkIcon = function(slot0, slot1)
	slot3 = slot1.propose and not slot1:ShowPropose()

	if slot0:Find("proposeShipCard(Clone)") then
		setActive(slot2, slot3)
	elseif slot3 then
		slot4 = pg.PoolMgr.GetInstance()

		slot4:GetUI("proposeShipCard", true, function (slot0)
			if IsNil(uv0) or uv0:Find("proposeShipCard(Clone)") then
				pg.PoolMgr.GetInstance():ReturnUI("proposeShipCard", slot0)
			else
				setParent(slot0, uv0, false)
			end
		end)
	end
end

flushShipCard = function(slot0, slot1)
	GetImageSpriteFromAtlasAsync("bg/star_level_card_" .. slot1:rarity2bgPrint(), "", findTF(slot0, "content/bg"))

	slot5 = slot1 and {
		"shipYardIcon/" .. slot1:getPainting(),
		slot1:getPainting()
	} or {
		"shipYardIcon/unknown",
		""
	}

	GetImageSpriteFromAtlasAsync(slot5[1], slot5[2], findTF(slot0, "content/ship_icon"))
	GetImageSpriteFromAtlasAsync("shiptype", shipType2print(slot1:getShipType()), findTF(slot0, "content/info/top/type"))
	setText(findTF(slot0, "content/dockyard/lv/Text"), defaultValue(slot1.level, 1))

	slot8 = slot1:getStar()
	slot9 = slot1:getMaxStar()
	slot10 = findTF(slot0, "content/front/stars")

	setActive(slot10, true)

	slot11 = findTF(slot10, "star_tpl")
	slot12 = slot10.childCount

	for slot16 = 1, Ship.CONFIG_MAX_STAR do
		slot17 = slot12 < slot16 and cloneTplTo(slot11, slot10) or slot10:GetChild(slot16 - 1)

		setActive(slot17, slot16 <= slot9)
		triggerToggle(slot17, slot16 <= slot8)
	end

	slot14, slot15 = slot1.GetFrameAndEffect(slot1)

	setShipCardFrame(findTF(slot0, "content/front/frame"), slot2, slot14)
	setFrameEffect(findTF(slot0, "content/front/bg_other"), slot15)
	setProposeMarkIcon(slot0.Find(slot0, "content/dockyard/propose"), slot1)
end

TweenItemAlphaAndWhite = function(slot0)
	LeanTween.cancel(slot0)

	slot1 = GetOrAddComponent(slot0, "CanvasGroup")
	slot1.alpha = 0

	LeanTween.alphaCanvas(slot1, 1, 0.2):setUseEstimatedTime(true)

	if findTF(slot0.transform, "white_mask") then
		setActive(slot2, false)
	end
end

ClearTweenItemAlphaAndWhite = function(slot0)
	LeanTween.cancel(slot0)

	GetOrAddComponent(slot0, "CanvasGroup").alpha = 0
end

getGroupOwnSkins = function(slot0)
	slot1 = {}
	slot3 = getProxy(ShipSkinProxy):getSkinList()

	if getProxy(CollectionProxy):getShipGroup(slot0) then
		for slot9, slot10 in ipairs(ShipGroup.getSkinList(slot0)) do
			if slot10.skin_type == ShipSkin.SKIN_TYPE_DEFAULT or table.contains(slot3, slot10.id) or slot10.skin_type == ShipSkin.SKIN_TYPE_REMAKE and slot4.trans or slot10.skin_type == ShipSkin.SKIN_TYPE_PROPOSE and slot4.married == 1 then
				slot1[slot10.id] = true
			end
		end
	end

	return slot1
end

split = function(slot0, slot1)
	slot2 = {}

	if not slot0 then
		return nil
	end

	slot3 = #slot0
	slot4 = 1

	while slot3 >= slot4 do
		if string.find(slot0, slot1, slot4) == nil then
			table.insert(slot2, string.sub(slot0, slot4, slot3))

			break
		end

		table.insert(slot2, string.sub(slot0, slot4, slot5 - 1))

		if slot5 == slot3 then
			table.insert(slot2, "")

			break
		end

		slot4 = slot5 + 1
	end

	return slot2
end

NumberToChinese = function(slot0, slot1)
	slot2 = ""

	for slot7 = 1, #slot0 do
		if string.sub(slot0, slot7, slot7) ~= "0" or slot8 == "0" and not slot1 then
			slot2 = slot1 and (slot3 >= 2 and (slot7 == 1 and (slot8 == "1" and i18n("number_" .. 10) or i18n("number_" .. slot8) .. i18n("number_" .. 10)) or i18n("number_" .. slot8) .. i18n("number_" .. 10) .. i18n("number_" .. slot8)) or i18n("number_" .. slot8) .. i18n("number_" .. 10) .. i18n("number_" .. slot8) .. i18n("number_" .. slot8)) or i18n("number_" .. slot8) .. i18n("number_" .. 10) .. i18n("number_" .. slot8) .. i18n("number_" .. slot8) .. i18n("number_" .. slot8)
		end
	end

	return slot2
end

getActivityTask = function(slot0, slot1)
	slot2 = getProxy(TaskProxy)
	slot5, slot6, slot7 = nil
	slot11 = #slot0:getConfig("config_data")

	for slot11 = math.max(slot0.data3, 1), math.min(slot0:getNDay(slot0.data1), slot11) do
		for slot16, slot17 in ipairs(_.flatten({
			slot3[slot11]
		})) do
			if slot2.getTaskById(slot2, slot17) then
				return slot5.id, slot5
			end

			if slot6 then
				if slot2.getFinishTaskById(slot2, slot17) then
					slot6 = slot7
				elseif slot1 then
					return slot17
				else
					return slot6.id, slot6
				end
			else
				slot6 = slot2.getFinishTaskById(slot2, slot17)
				slot7 = slot7 or slot17
			end
		end
	end

	if slot6 then
		return slot6.id, slot6
	else
		return slot7
	end
end

setImageFromImage = function(slot0, slot1, slot2)
	GetComponent(slot0, "Image").sprite = GetComponent(slot1, "Image").sprite

	if slot2 then
		slot3.SetNativeSize(slot3)
	end
end

skinTimeStamp = function(slot0)
	slot1, slot2, slot3, slot4 = pg.TimeMgr.GetInstance():parseTimeFrom(slot0)

	if slot1 >= 1 then
		return i18n("limit_skin_time_day", slot1)
	elseif slot1 <= 0 and slot2 > 0 then
		return i18n("limit_skin_time_day_min", slot2, slot3)
	elseif slot1 <= 0 and slot2 <= 0 and (slot3 > 0 or slot4 > 0) then
		return i18n("limit_skin_time_min", math.max(slot3, 1))
	elseif slot1 <= 0 and slot2 <= 0 and slot3 <= 0 and slot4 <= 0 then
		return i18n("limit_skin_time_overtime")
	end
end

skinCommdityTimeStamp = function(slot0)
	if math.floor(math.max(slot0 - pg.TimeMgr.GetInstance():GetServerTime(), 0) / 86400) > 0 then
		return i18n("time_remaining_tip") .. slot3 .. i18n("word_date")
	elseif math.floor(slot2 / 3600) > 0 then
		return i18n("time_remaining_tip") .. slot4 .. i18n("word_hour")
	elseif math.floor(slot2 / 60) > 0 then
		return i18n("time_remaining_tip") .. slot5 .. i18n("word_minute")
	else
		return i18n("time_remaining_tip") .. slot2 .. i18n("word_second")
	end
end

InstagramTimeStamp = function(slot0)
	if (pg.TimeMgr.GetInstance():GetServerTime() - slot0) / 86400 > 1 then
		return i18n("ins_word_day", math.floor(slot3))
	elseif slot2 / 3600 > 1 then
		return i18n("ins_word_hour", math.floor(slot4))
	elseif slot2 / 60 > 1 then
		return i18n("ins_word_minu", math.floor(slot5))
	else
		return i18n("ins_word_minu", 1)
	end
end

InstagramReplyTimeStamp = function(slot0)
	if (pg.TimeMgr.GetInstance():GetServerTime() - slot0) / 86400 > 1 then
		return i18n1(math.floor(slot3) .. "d")
	elseif slot2 / 3600 > 1 then
		return i18n1(math.floor(slot4) .. "h")
	elseif slot2 / 60 > 1 then
		return i18n1(math.floor(slot5) .. "min")
	else
		return i18n1("1min")
	end
end

attireTimeStamp = function(slot0)
	slot1, slot2, slot3, slot4 = pg.TimeMgr.GetInstance():parseTimeFrom(slot0)

	if slot1 <= 0 and slot2 <= 0 and slot3 <= 0 and slot4 <= 0 then
		return i18n("limit_skin_time_overtime")
	else
		return i18n("attire_time_stamp", slot1, slot2, slot3)
	end
end

checkExist = function(slot0, ...)
	for slot5, slot6 in ipairs({
		...
	}) do
		if slot0 == nil then
			break
		end

		assert(type(slot0) == "table", "type error : intermediate target should be table")
		assert(type(slot6) == "table", "type error : param should be table")

		slot0 = (type(slot0[slot6[1]]) ~= "function" or slot0[slot6[1]](slot0, unpack(slot6[2] or {}))) and slot0[slot6[1]](slot0, unpack(slot6[2] or ))[slot6[1]]
	end

	return slot0
end

AcessWithinNull = function(slot0, slot1)
	if slot0 == nil then
		return
	end

	assert(type(slot0) == "table")

	return slot0[slot1]
end

showRepairMsgbox = function()
	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		hideYes = true,
		hideNo = true,
		content = i18n("resource_verify_warn"),
		custom = {
			{
				text = i18n("msgbox_repair_painting"),
				onCallback = function ()
					if PathMgr.FileExists(Application.persistentDataPath .. "/hashes-painting.csv") then
						BundleWizard.Inst:GetGroupMgr("PAINTING"):StartVerifyForLua()
					else
						pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
					end
				end
			},
			{
				text = i18n("msgbox_repair_l2d"),
				onCallback = function ()
					if PathMgr.FileExists(Application.persistentDataPath .. "/hashes-live2d.csv") then
						BundleWizard.Inst:GetGroupMgr("L2D"):StartVerifyForLua()
					else
						pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
					end
				end
			},
			{
				text = i18n("msgbox_repair"),
				onCallback = function ()
					if PathMgr.FileExists(Application.persistentDataPath .. "/hashes.csv") then
						BundleWizard.Inst:GetGroupMgr("DEFAULT_RES"):StartVerifyForLua()
					else
						pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
					end
				end
			}
		}
	})
end

resourceVerify = function(slot0, slot1)
	if CSharpVersion > 35 then
		BundleWizard.Inst:GetGroupMgr("DEFAULT_RES"):StartVerifyForLua()

		return
	end

	slot3 = nil
	slot4 = PathMgr.ReadAllLines(Application.persistentDataPath .. "/hashes.csv")
	slot5 = {}

	if slot0 then
		setActive(slot0, true)
	else
		pg.UIMgr.GetInstance():LoadingOn()
	end

	slot6 = function()
		if uv0 then
			setActive(uv0, false)
		else
			pg.UIMgr.GetInstance():LoadingOff()
		end

		print(uv1)

		if uv1 then
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = i18n("resource_verify_fail", ""),
				onYes = function ()
					VersionMgr.Inst:DeleteCacheFiles()
					Application.Quit()
				end
			})
		else
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = i18n("resource_verify_success")
			})
		end
	end

	slot8 = nil

	(function (slot0)
		if slot0 < 0 then
			uv0()

			return
		end

		if uv1 then
			setSlider(uv1, 0, uv2, uv2 - slot0)
		end

		slot1 = string.split(uv3[slot0], ",")
		slot3 = slot1[3]

		if PathMgr.FileExists(PathMgr.getAssetBundle(slot1[1])) and slot3 == HashUtil.CalcMD5(PathMgr.ReadAllBytes(PathMgr.getAssetBundle(slot2))) then
			onNextTick(function ()
				uv0(uv1 - 1)
			end)

			return
		end

		uv5 = slot2

		uv0()
	end)(slot4.Length - 1)
end

splitByWordEN = function(slot0, slot1)
	slot3 = ""
	slot4 = ""
	slot6 = slot1.GetComponent(slot1, typeof(Text))
	slot7 = slot1.GetComponent(slot1, typeof(RectTransform)).rect.width

	for slot11, slot12 in ipairs(string.split(slot0, " ")) do
		slot13 = slot4

		setText(slot1, slot4 == "" and slot12 or slot4 .. " " .. slot12)

		if slot7 < slot6.preferredWidth then
			slot3 = slot3 == "" and slot13 or slot3 .. "\n" .. slot13
			slot4 = slot12
		end

		if slot11 >= #slot2 then
			slot3 = slot3 == "" and slot4 or slot3 .. "\n" .. slot4
		end
	end

	return slot3
end

checkBirthFormat = function(slot0)
	if #slot0 ~= 8 then
		return false
	end

	slot1 = 0
	slot2 = #slot0

	while slot1 < slot2 do
		if string.byte(slot0, slot1 + 1) < 48 or slot3 > 57 then
			return false
		end

		slot1 = slot1 + 1
	end

	return true
end

isHalfBodyLive2D = function(slot0)
	return _.any({
		"biaoqiang",
		"z23",
		"lafei",
		"lingbo",
		"mingshi",
		"xuefeng"
	}, function (slot0)
		return slot0 == uv0
	end)
end

GetServerState = function(slot0)
	slot1 = -1
	slot2 = 0
	slot3 = 1
	slot4 = 2
	slot5 = NetConst.GetServerStateUrl()

	if PLATFORM_CODE == PLATFORM_CH then
		slot5 = string.gsub(slot5, "https", "http")
	end

	slot6 = VersionMgr.Inst

	slot6:WebRequest(slot5, function (slot0, slot1)
		slot2 = true
		slot3 = false

		for slot7 in string.gmatch(slot1, "\"state\":%d") do
			if slot7 ~= "\"state\":1" then
				slot2 = false
			end

			slot3 = true
		end

		if not slot3 then
			slot2 = false
		end

		if uv0 ~= nil then
			uv0(slot2 and uv1 or uv2)
		end
	end)
end

setScrollText = function(slot0, slot1)
	GetOrAddComponent(slot0, "ScrollText"):SetText(slot1)
end

changeToScrollText = function(slot0, slot1)
	assert(GetComponent(slot0, typeof(Text)), "without component<Text>")

	if not slot0.Find(slot0, "subText") then
		slot3 = cloneTplTo(slot0, slot0, "subText")

		eachChild(slot0, function (slot0)
			setActive(slot0, slot0 == uv0)
		end)

		slot0.GetComponent(slot0, typeof(Text)).enabled = false
	end

	setScrollText(slot3, slot1)
end

setScrollTextWithSize = function(slot0, slot1, slot2, slot3)
	slot4 = slot3 < GetPerceptualSize(slot2)

	setActive(slot1, slot4)
	setActive(slot0, not slot4)

	if slot4 then
		setScrollText(slot1, slot2)
	else
		setText(slot0, slot2)
	end
end

slot19, slot20, slot21, slot22 = nil

slot19 = function(slot0, slot1, slot2)
	slot3 = slot0.Find(slot0, "base")
	slot4, slot5, slot6 = Equipment.GetInfoTrans(slot1, slot2)

	if slot1.nextValue then
		slot8, slot9 = Equipment.GetInfoTrans({
			name = slot1.name,
			type = slot1.type,
			value = slot1.nextValue
		}, slot2)
		slot5 = slot5 .. setColorStr("   >   " .. slot9, COLOR_GREEN)
	end

	setText(slot3.Find(slot3, "name"), slot4)

	if slot6 then
		setText(slot3.Find(slot3, "value"), slot5 .. ("<color=#afff72>(+" .. ys.Battle.BattleConst.UltimateBonus.AuxBoostValue * 100 .. "%)</color>"))
	else
		setText(slot3.Find(slot3, "value"), slot5)
	end

	setActive(slot3:Find("value/up"), slot1.compare and slot1.compare > 0)
	setActive(slot3:Find("value/down"), slot1.compare and slot1.compare < 0)
	triggerToggle(slot3, slot1.lock_open)

	if not slot1.lock_open and slot1.sub and #slot1.sub > 0 then
		GetComponent(slot3, typeof(Toggle)).enabled = true
	else
		setActive(slot3.Find(slot3, "name/close"), false)
		setActive(slot3.Find(slot3, "name/open"), false)

		GetComponent(slot3, typeof(Toggle)).enabled = false
	end
end

slot20 = function(slot0, slot1, slot2, slot3)
	uv0(slot0, slot2, slot3)

	if not slot2.sub or #slot2.sub == 0 then
		return
	end

	uv1(slot0.Find(slot0, "subs"), slot1, slot2.sub, slot3)
end

slot21 = function(slot0, slot1, slot2, slot3)
	removeAllChildren(slot0)
	uv0(slot0, slot1, slot2, slot3)
end

slot22 = function(slot0, slot1, slot2, slot3)
	for slot7, slot8 in ipairs(slot2) do
		uv0(cloneTplTo(slot1, slot0), slot1, slot8, slot3)
	end
end

updateEquipInfo = function(slot0, slot1, slot2, slot3)
	uv0(slot0.Find(slot0, "attrs"), slot0.Find(slot0, "attr_tpl"), slot1.attrs, slot3)
	setActive(slot0.Find(slot0, "skill"), slot2)

	if slot2 then
		uv1(slot0.Find(slot0, "skill/attr"), slot4, {
			name = i18n("skill"),
			value = setColorStr(slot2.name, "#FFDE00FF")
		}, slot3)
		setText(slot0.Find(slot0, "skill/value/Text"), getSkillDescGet(slot2.id))
	end

	setActive(slot0:Find("weapon"), #slot1.weapon.sub > 0)

	if #slot1.weapon.sub > 0 then
		uv0(slot0.Find(slot0, "weapon"), slot4, {
			slot1.weapon
		}, slot3)
	end

	setActive(slot0:Find("equip_info"), #slot1.equipInfo.sub > 0)

	if #slot1.equipInfo.sub > 0 then
		uv0(slot0.Find(slot0, "equip_info"), slot4, {
			slot1.equipInfo
		}, slot3)
	end

	uv1(slot0:Find("part/attr"), slot4, {
		name = i18n("equip_info_23")
	}, slot3)

	slot6 = slot0:Find("part/value"):Find("label")
	slot7 = {}
	slot8 = {}

	if #slot1.part[1] == 0 and #slot1.part[2] == 0 then
		setmetatable(slot7, {
			__index = function (slot0, slot1)
				return true
			end
		})
		setmetatable(slot8, {
			__index = function (slot0, slot1)
				return true
			end
		})
	else
		for slot12, slot13 in ipairs(slot1.part[1]) do
			slot7[slot13] = true
		end

		for slot12, slot13 in ipairs(slot1.part[2]) do
			slot8[slot13] = true
		end
	end

	UIItemList.StaticAlign(slot5, slot6, #ShipType.MergeFengFanType(ShipType.FilterOverQuZhuType(ShipType.AllShipType), slot7, slot8), function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot3 = uv0[slot1]

			GetImageSpriteFromAtlasAsync("shiptype", ShipType.Type2CNLabel(slot3), slot2)
			setActive(slot2:Find("main"), uv1[slot3] and not uv2[slot3])
			setActive(slot2:Find("sub"), uv2[slot3] and not uv1[slot3])
			setImageAlpha(slot2, not uv1[slot3] and not uv2[slot3] and 0.3 or 1)
		end
	end)
end

updateEquipUpgradeInfo = function(slot0, slot1, slot2)
	uv0(slot0:Find("attrs"), slot0:Find("attr_tpl"), slot1.attrs, slot2)
	setActive(slot0:Find("weapon"), #slot1.weapon.sub > 0)

	if #slot1.weapon.sub > 0 then
		uv0(slot0.Find(slot0, "weapon"), slot3, {
			slot1.weapon
		}, slot2)
	end

	setActive(slot0:Find("equip_info"), #slot1.equipInfo.sub > 0)

	if #slot1.equipInfo.sub > 0 then
		uv0(slot0.Find(slot0, "equip_info"), slot3, {
			slot1.equipInfo
		}, slot2)
	end
end

SetCanvasOverrideSorting = function(slot0, slot1)
	slot2 = slot0.parent

	slot0.SetParent(slot0, pg.LayerWeightMgr.GetInstance().uiOrigin, false)

	if isActive(slot0) then
		GetOrAddComponent(slot0, typeof(Canvas)).overrideSorting = slot1
	else
		setActive(slot0, true)

		GetOrAddComponent(slot0, typeof(Canvas)).overrideSorting = slot1

		setActive(slot0, false)
	end

	slot0.SetParent(slot0, slot2, false)
end

SetTFLayerOrder = function(slot0, slot1)
	slot2 = {}

	table.insertto(slot2, slot0:GetComponentsInChildren(typeof(Renderer), true):ToTable())
	table.insertto(slot2, slot0:GetComponentsInChildren(typeof(Canvas), true):ToTable())

	for slot8, slot9 in ipairs(slot2) do
		slot9.sortingOrder = slot1
	end
end

createNewGameObject = function(slot0, slot1)
	slot2 = GameObject.New()

	if slot0 then
		slot2.name = "model"
	end

	slot2.layer = slot1 or Layer.UI

	return GetOrAddComponent(slot2, "RectTransform")
end

CreateShell = function(slot0)
	if type(slot0) ~= "table" and type(slot0) ~= "userdata" then
		return slot0
	end

	return setmetatable({}, setmetatable({
		__index = slot0
	}, slot0))
end

CameraFittingSettin = function(slot0)
	slot1 = GetComponent(slot0, typeof(Camera))

	if 1.7777777777777777 > Screen.width / Screen.height then
		slot4 = slot3 / slot2
		slot1.rect = uv0.Rect.New(0, (1 - slot4) / 2, 1, slot4)
	end
end

SwitchSpecialChar = function(slot0, slot1)
	if PLATFORM_CODE ~= PLATFORM_US then
		slot0 = slot0:gsub(" ", " "):gsub("\t", "    ")
	end

	if not slot1 then
		slot0 = slot0.gsub(slot0, "\n", " ")
	end

	return slot0
end

AfterCheck = function(slot0, slot1)
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot2[slot6] = slot7[1]()
	end

	slot1()

	for slot6, slot7 in ipairs(slot0) do
		if slot2[slot6] ~= slot7[1]() then
			slot7[2]()
		end

		slot2[slot6] = slot7[1]()
	end
end

CompareFuncs = function(slot0, slot1)
	slot2 = {}

	slot3 = function(slot0, slot1)
		uv0[slot0] = uv0[slot0] or {}
		uv0[slot0][slot1] = uv0[slot0][slot1] or uv1[slot0](slot1)

		return uv0[slot0][slot1]
	end

	return function (slot0, slot1)
		slot2 = 1

		while slot2 <= #uv0 do
			if uv1(slot2, slot0) == uv1(slot2, slot1) then
				slot2 = slot2 + 1
			else
				return slot3 < slot4
			end
		end

		return tobool(uv2)
	end
end

DropResultIntegration = function(slot0)
	slot1 = {}
	slot2 = 1

	while slot2 <= #slot0 do
		slot1[slot3] = slot1[slot0[slot2].type] or {}

		if slot1[slot3][slot0[slot2].id] then
			slot5 = slot0[slot1[slot3][slot4]]
			slot5.count = slot5.count + table.remove(slot0, slot2).count
		else
			slot1[slot3][slot4] = slot2
			slot2 = slot2 + 1
		end
	end

	table.sort(slot0, CompareFuncs({
		function (slot0)
			slot2 = slot0.id

			if slot0.type == DROP_TYPE_SHIP then
				return 1
			elseif slot1 == DROP_TYPE_RESOURCE then
				if slot2 == 1 then
					return 2
				else
					return 3
				end
			elseif slot1 == DROP_TYPE_ITEM then
				if slot2 == 59010 then
					return 4
				elseif slot2 == 59900 then
					return 5
				elseif (Item.getConfigData(slot2) and slot3.type or 0) == 9 then
					return 6
				elseif slot4 == 5 then
					return 7
				elseif slot4 == 4 then
					return 8
				elseif slot4 == 7 then
					return 9
				end
			elseif slot1 == DROP_TYPE_VITEM and slot2 == 59011 then
				return 4
			end

			return 100
		end,
		function (slot0)
			slot1 = nil

			if slot0.type == DROP_TYPE_SHIP then
				slot1 = pg.ship_data_statistics[slot0.id]
			elseif slot0.type == DROP_TYPE_ITEM then
				slot1 = Item.getConfigData(slot0.id)
			end

			return (slot1 and slot1.rarity or 0) * -1
		end,
		function (slot0)
			return slot0.id
		end
	}))
end

slot23 = function()
	slot0 = {}
	slot1 = pg.TimeMgr.GetInstance():GetServerTime()

	for slot5, slot6 in ipairs(pg.login.all) do
		if pg.login[slot6].date ~= "stop" then
			slot7, slot8 = parseTimeConfig(pg.login[slot6].date)

			assert(not slot8)

			if pg.TimeMgr.GetInstance():inTime(slot7, slot1) then
				table.insert(slot0, slot6)
			end
		end
	end

	slot2 = function(slot0)
		if type(pg.login[slot0].effective_channel) == "table" then
			return slot1
		end

		if not slot1 or slot1 <= 0 then
			return {}
		end

		return {
			slot1
		}
	end

	slot3 = {}

	if PLATFORM_CODE == PLATFORM_CH then
		slot4 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()

		for slot8, slot9 in ipairs(slot0) do
			if _.any(slot2(slot9), function (slot0)
				return slot0 == uv0
			end) or #slot10 == 0 then
				table.insert(slot3, slot9)
			end
		end
	else
		for slot7, slot8 in ipairs(slot0) do
			if #slot2(slot8) == 0 then
				table.insert(slot3, slot8)
			end
		end
	end

	if #slot3 <= 0 then
		return 1
	end

	if #slot3 == 1 then
		return slot3[1]
	end

	table.sort(slot3, function (slot0, slot1)
		if #uv0(slot0) == #uv0(slot1) then
			return slot1 < slot0
		else
			return #slot2 > #slot3
		end
	end)

	return slot3[1]
end

getLoginConfig = function()
	if LOGIN_HX and PlayerProxy.GetDeviceMaxPlayerLevel() <= pg.gameset.LOGIN_HX_LV.key_value then
		return false, "login", "", false, ""
	end

	slot1 = pg.TimeMgr.GetInstance():GetServerTime()
	slot3 = pg.login[uv0()].login_static ~= "" and slot3 or "login"
	slot5 = pg.login[slot2].login_cri ~= "" and true or false
	slot6 = pg.login[slot2].op_play == 1 and true or false
	slot8 = ""

	if not noEmptyStr(pg.login[slot2].op_time) or slot7 == "stop" then
		slot6 = false
	else
		slot9, slot10 = parseTimeConfig(pg.login[slot2].date)

		assert(not slot10)

		slot8 = table.concat(slot9[2][1])

		if not pg.TimeMgr.GetInstance():inTime(slot9, slot1) then
			slot6 = false
		end
	end

	return slot5, slot5 and slot4 or slot3, pg.login[slot2].bgm, slot6, slot8
end

setIntimacyIcon = function(slot0, slot1, slot2)
	slot3 = {}
	slot4 = nil

	seriesAsync({
		function (slot0)
			if uv0.childCount > 0 then
				uv1 = uv0:GetChild(0)

				slot0()
			else
				LoadAndInstantiateAsync("template", "intimacytpl", function (slot0)
					if uv0.childCount == 0 then
						uv1 = tf(slot0)

						setParent(uv1, uv0)
						uv2()
					end
				end)
			end
		end,
		function (slot0)
			setImageAlpha(uv0, uv1 and 0 or 1)
			eachChild(uv0, function (slot0)
				setActive(slot0, false)
			end)

			if uv1 then
				if not uv0:Find(uv1 .. "(Clone)") then
					LoadAndInstantiateAsync("ui", uv1, function (slot0)
						setParent(slot0, uv0)
						setActive(slot0, true)
					end)
				else
					setActive(slot1, true)
				end
			elseif uv2 then
				setImageSprite(uv0, GetSpriteFromAtlas("energy", uv2), true)
			else
				assert(false, "param error")
			end
		end
	})
end

slot24 = nil

nowWorld = function()
	uv0 = uv0 or getProxy(WorldProxy)

	return uv0 and uv0.world
end

removeWorld = function()
	uv0.world:Dispose()

	uv0.world = nil
	uv0 = nil
end

switch = function(slot0, slot1, slot2, ...)
	while type(slot1[slot0]) ~= "function" do
		if slot1[slot0] == nil then
			return existCall(slot2, ...)
		else
			slot0 = slot1[slot0]
		end
	end

	return slot1[slot0](...)
end

parseTimeConfig = function(slot0)
	if type(slot0[1]) == "table" then
		return slot0[2], slot0[1]
	else
		return slot0
	end
end

slot25 = {
	__add = function (slot0, slot1)
		return NewPos(slot0.x + slot1.x, slot0.y + slot1.y)
	end,
	__sub = function (slot0, slot1)
		return NewPos(slot0.x - slot1.x, slot0.y - slot1.y)
	end,
	__mul = function (slot0, slot1)
		if type(slot1) == "number" then
			return NewPos(slot0.x * slot1, slot0.y * slot1)
		else
			return NewPos(slot0.x * slot1.x, slot0.y * slot1.y)
		end
	end,
	__eq = function (slot0, slot1)
		return slot0.x == slot1.x and slot0.y == slot1.y
	end,
	__tostring = function (slot0)
		return slot0.x .. "_" .. slot0.y
	end
}

NewPos = function(slot0, slot1)
	assert(slot0 and slot1)

	slot2 = setmetatable({
		x = slot0,
		y = slot1
	}, uv0)

	slot2.SqrMagnitude = function(slot0)
		return slot0.x * slot0.x + slot0.y * slot0.y
	end

	slot2.Normalize = function(slot0)
		if slot0:SqrMagnitude() > 1e-05 then
			return slot0 * 1 / math.sqrt(slot1)
		else
			return NewPos(0, 0)
		end
	end

	return slot2
end

slot26 = nil

Timekeeping = function()
	warning(Time.realtimeSinceStartup - (uv0 or Time.realtimeSinceStartup), Time.realtimeSinceStartup)

	uv0 = Time.realtimeSinceStartup
end

GetRomanDigit = function(slot0)
	return string.char(226, 133, 160 + slot0 - 1)
end

GetRomanDigitPlus = function(slot0)
	if slot0 > 0 and slot0 <= 10 then
		return GetRomanDigit(slot0)
	else
		return switch(slot0, {
			[11] = function ()
				return "XI"
			end
		}, function ()
			return uv0
		end)
	end
end

quickPlayAnimator = function(slot0, slot1)
	slot0:GetComponent(typeof(Animator)):Play(slot1, -1, 0)
end

quickCheckAndPlayAnimator = function(slot0, slot1)
	slot2 = slot0:GetComponent(typeof(Animator))
	slot2.enabled = true

	if slot2:HasState(0, Animator.StringToHash(slot1)) then
		slot2:Play(slot1, -1, 0)
	end
end

quickPlayAnimation = function(slot0, slot1)
	slot2 = slot0:GetComponent(typeof(Animation))

	slot2:Stop()
	slot2:Play(slot1)
end

getSurveyUrl = function(slot0)
	slot1 = pg.survey_data_template[slot0]
	slot2 = nil

	if not IsUnityEditor then
		if PLATFORM_CODE == PLATFORM_CH then
			if getProxy(UserProxy):GetCacheGatewayInServerLogined() == PLATFORM_ANDROID then
				if LuaHelper.GetCHPackageType() == PACKAGE_TYPE_BILI then
					slot2 = slot1.main_url
				else
					slot2 = slot1.uo_url
				end
			elseif slot3 == PLATFORM_IPHONEPLAYER then
				slot2 = slot1.ios_url
			end
		elseif PLATFORM_CODE == PLATFORM_US or PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_KR then
			slot2 = slot1.main_url
		end
	else
		slot2 = slot1.main_url
	end

	slot3 = getProxy(PlayerProxy):getRawData().id
	slot5 = nil
	slot12 = {
		slot3,
		getProxy(UserProxy):getRawData().arg2 or "",
		PLATFORM == PLATFORM_ANDROID and 1 or PLATFORM == PLATFORM_IPHONEPLAYER and 2 or 3,
		getProxy(ServerProxy):getRawData()[getProxy(UserProxy):getRawData() and slot6.server or 0] and slot7.id or "",
		getProxy(PlayerProxy):getRawData().level,
		slot3 .. "_" .. slot0
	}

	if slot2 then
		for slot16, slot17 in ipairs(slot12) do
			slot11 = string.gsub(slot11, "$" .. slot16, tostring(slot17))
		end
	end

	originalPrint("survey url", tostring(slot11))

	return slot11
end

GetMoneySymbol = function()
	if PLATFORM_CH == PLATFORM_CODE then
		return "￥"
	elseif PLATFORM_JP == PLATFORM_CODE then
		return "￥"
	elseif PLATFORM_KR == PLATFORM_CODE then
		return "₩"
	elseif PLATFORM_US == PLATFORM_CODE then
		return "$"
	elseif PLATFORM_CHT == PLATFORM_CODE then
		return "TWD"
	end

	return ""
end

FilterVarchar = function(slot0)
	assert(type(slot0) == "string" or type(slot0) == "table")

	if slot0 == "" then
		return nil
	end

	return slot0
end

getGameset = function(slot0)
	slot1 = pg.gameset[slot0]

	assert(slot1)

	return {
		slot1.key_value,
		slot1.description
	}
end

getDorm3dGameset = function(slot0)
	slot1 = pg.dorm3d_set[slot0]

	assert(slot1)

	return {
		slot1.key_value_int,
		slot1.key_value_varchar
	}
end

GetChargePrice = function(slot0)
	if PLATFORM_CODE == PLATFORM_US then
		return math.floor(slot0 / 100) .. "." .. slot0 - math.floor(slot0 / 100) * 100
	else
		return slot0
	end
end

GetItemsOverflowDic = function(slot0)
	slot0 = slot0 or {}
	slot1 = {
		[DROP_TYPE_ITEM] = {},
		[DROP_TYPE_RESOURCE] = {},
		[DROP_TYPE_EQUIP] = 0,
		[DROP_TYPE_SHIP] = 0,
		[DROP_TYPE_WORLD_ITEM] = 0
	}

	while #slot0 > 0 do
		switch(table.remove(slot0).type, {
			[DROP_TYPE_ITEM] = function ()
				if uv0:getConfig("open_directly") == 1 then
					slot3 = "display_icon"

					for slot3, slot4 in ipairs(uv0:getConfig(slot3)) do
						slot5 = Drop.Create(slot4)
						slot5.count = slot5.count * uv0.count

						table.insert(uv1, slot5)
					end
				elseif uv0:getSubClass():IsShipExpType() then
					uv2[uv0.type][uv0.id] = defaultValue(uv2[uv0.type][uv0.id], 0) + uv0.count
				end
			end,
			[DROP_TYPE_RESOURCE] = function ()
				uv0[uv1.type][uv1.id] = defaultValue(uv0[uv1.type][uv1.id], 0) + uv1.count
			end,
			[DROP_TYPE_EQUIP] = function ()
				uv0[uv1.type] = uv0[uv1.type] + uv1.count
			end,
			[DROP_TYPE_SHIP] = function ()
				uv0[uv1.type] = uv0[uv1.type] + uv1.count
			end,
			[DROP_TYPE_WORLD_ITEM] = function ()
				uv0[uv1.type] = uv0[uv1.type] + uv1.count
			end
		})
	end

	return slot1
end

CheckOverflow = function(slot0, slot1)
	slot2 = {}
	slot3 = slot0[DROP_TYPE_RESOURCE][PlayerConst.ResGold] or 0
	slot4 = slot0[DROP_TYPE_RESOURCE][PlayerConst.ResOil] or 0
	slot5 = slot0[DROP_TYPE_EQUIP]
	slot6 = slot0[DROP_TYPE_SHIP]
	slot7 = getProxy(PlayerProxy):getRawData()
	slot8 = false

	if slot1 then
		slot10 = slot7.OverStore(slot7, PlayerConst.ResStoreOil, slot4)

		if slot7.OverStore(slot7, PlayerConst.ResStoreGold, slot3) > 0 or slot10 > 0 then
			slot2.isStoreOverflow = {
				slot9,
				slot10
			}
		end
	else
		if slot3 > 0 and slot7.GoldMax(slot7, slot3) then
			return false, "gold"
		end

		if slot4 > 0 and slot7.OilMax(slot7, slot4) then
			return false, "oil"
		end
	end

	slot2.isExpBookOverflow = {}

	for slot12, slot13 in pairs(slot0[DROP_TYPE_ITEM]) do
		if Item.getConfigData(slot12).max_num < getProxy(BagProxy):getItemCountById(slot12) + slot13 then
			table.insert(slot2.isExpBookOverflow, slot12)
		end
	end

	slot9 = getProxy(EquipmentProxy):getCapacity()

	if slot5 > 0 and slot7.getMaxEquipmentBag(slot7) <= slot9 then
		return false, "equip"
	end

	slot10 = getProxy(BayProxy):getShipCount()

	if slot6 > 0 and slot7.getMaxShipBag(slot7) < slot6 + slot10 then
		return false, "ship"
	end

	return true, slot2
end

CheckEquipLimit = function(slot0)
	slot1 = {}

	for slot5, slot6 in pairs(slot0) do
		if slot6.type == DROP_TYPE_EQUIP and pg.equip_data_limit[slot6.getConfig(slot6, "group")] then
			slot1[slot7] = defaultValue(slot1[slot7], 0) + slot6.count
		end
	end

	slot2 = {}

	for slot6, slot7 in pairs(slot1) do
		if pg.equip_data_limit[slot6].max < underscore.reduce(pg.equip_data_template.get_id_list_by_group[slot6], 0, function (slot0, slot1)
			return slot0 + (getProxy(EquipmentProxy):getEquipmentById(slot1) and slot2.count or 0) + getProxy(BayProxy):GetEquipCountInShips(slot1)
		end) + slot7 then
			table.insert(slot2, {
				slot6,
				slot10 + slot7 - slot8.max
			})
		end
	end

	if #slot2 == 0 then
		return false
	end

	return slot2
end

CheckShipExpOverflow = function(slot0)
	slot1 = getProxy(BagProxy)

	for slot5, slot6 in pairs(slot0[DROP_TYPE_ITEM]) do
		if Item.getConfigData(slot5).max_num < slot1.getItemCountById(slot1, slot5) + slot6 then
			return false
		end
	end

	return true
end

slot27 = {
	[17.0] = "item_type17_tip2",
	tech = "techpackage_item_use_confirm",
	[16.0] = "item_type16_tip2",
	[11.0] = "equip_skin_detail_tip",
	[13.0] = "item_type13_tip2"
}

RegisterDetailButton = function(slot0, slot1, slot2)
	Drop.Change(slot2)
	switch(slot2.type, {
		[DROP_TYPE_ITEM] = function ()
			if Item.StaticIsExchangeSkinType(uv0:getConfig("type"), uv0:getConfig("virtual_type")) then
				slot0 = Item.New({
					id = uv0.id
				})
				slot2 = slot0:getConfig("usage_arg")[3]

				if slot0:IsVItemSkinCoupon() or Item.InTimeLimitSkinAssigned(uv0.id) then
					slot2 = table.mergeArray(slot1[2], slot2, true)
				end

				slot3 = {}

				for slot7, slot8 in ipairs(slot1[2]) do
					slot3[slot8] = true
				end

				onButton(uv1, uv2, function ()
					uv0:closeView()
					pg.m02:sendNotification(GAME.LOAD_LAYERS, {
						parentContext = getProxy(ContextProxy):getCurrentContext(),
						context = Context.New({
							viewComponent = NewSelectSkinLayer,
							mediator = NewSkinAtlasMediator,
							data = {
								mode = SelectSkinLayer.MODE_VIEW,
								itemId = uv1.id,
								selectableSkinList = underscore.map(uv2, function (slot0)
									return SelectableSkin.New({
										id = slot0,
										isTimeLimit = uv0[slot0] or false
									})
								end)
							}
						})
					})
				end, SFX_PANEL)
				setActive(uv2, true)

				return
			end

			if uv0:getConfig("usage") ~= ItemUsage.EX_RE_MAP then
				if uv3[getProxy(TechnologyProxy):getItemCanUnlockBluePrint(uv0.id) and "tech" or uv0:getConfig("type")] then
					slot1 = {
						item2Row = true,
						content = i18n(uv3[slot0]),
						itemList = underscore.map(slot3:getConfig("display_icon"), function (slot0)
							return Drop.Create(slot0)
						end)
					}
					slot3 = uv0

					if slot0 == 11 then
						onButton(uv1, uv2, function ()
							uv0:emit(BaseUI.ON_DROP_LIST_OWN, uv1)
						end, SFX_PANEL)
					else
						onButton(uv1, uv2, function ()
							uv0:emit(BaseUI.ON_DROP_LIST, uv1)
						end, SFX_PANEL)
					end
				end

				setActive(uv2, tobool(uv3[slot0]))
			end
		end,
		[DROP_TYPE_EQUIP] = function ()
			onButton(uv0, uv1, function ()
				uv0:emit(BaseUI.ON_DROP, uv1)
			end, SFX_PANEL)
			setActive(uv1, true)
		end,
		[DROP_TYPE_SPWEAPON] = function ()
			onButton(uv0, uv1, function ()
				uv0:emit(BaseUI.ON_DROP, uv1)
			end, SFX_PANEL)
			setActive(uv1, true)
		end,
		[DROP_TYPE_GALLERY] = function ()
			onButton(uv0, uv1, function ()
				uv0:emit(BaseUI.ON_NEW_STYLE_DROP, {
					useDeepShow = true,
					drop = uv1
				})
			end, SFX_PANEL)
			setActive(uv1, true)
		end
	}, function ()
		setActive(uv0, false)
	end)
end

RegisterNewStyleDetailButton = function(slot0, slot1, slot2)
	Drop.Change(slot2)
	switch(slot2.type, {
		[DROP_TYPE_ITEM] = function ()
			if uv1[getProxy(TechnologyProxy):getItemCanUnlockBluePrint(uv0.id) and "tech" or uv0:getConfig("type")] then
				slot1 = {
					useDeepShow = true,
					showOwn = slot0 == 11,
					content = i18n(uv1[slot0]),
					itemList = underscore.map(uv0:getConfig("display_icon"), function (slot0)
						return Drop.Create(slot0)
					end)
				}

				onButton(uv2, uv3, function ()
					uv0:emit(BaseUI.ON_NEW_STYLE_ITEMS, uv1)
				end, SFX_PANEL)
			end

			setActive(uv3, tobool(uv1[slot0]))
		end
	}, function ()
		setActive(uv0, false)
	end)
end

UpdateOwnDisplay = function(slot0, slot1)
	slot2, slot3 = slot1:getOwnedCount()

	setActive(slot0, slot3 and slot2 > 0)

	if slot3 and slot2 > 0 then
		setText(slot0.Find(slot0, "label"), i18n("word_own1"))
		setText(slot0.Find(slot0, "Text"), slot2)
	end
end

Damp = function(slot0, slot1, slot2)
	if Mathf.Max(1, slot1) < Mathf.Epsilon or Mathf.Abs(slot0) < slot3 then
		return slot0
	end

	if slot2 < slot3 then
		return 0
	end

	return slot0 * (1 - Mathf.Exp(-4.605170186 * slot2 / slot1))
end

checkCullResume = function(slot0, slot1)
	if slot1 or not ReflectionHelp.RefCallMethodEx(typeof("UnityEngine.CanvasRenderer"), "GetMaterial", GetComponent(slot0, "CanvasRenderer"), {
		typeof("System.Int32")
	}, {
		0
	}) then
		for slot6, slot7 in ipairs(slot0:GetComponentsInChildren(typeof(uv0.UI.Graphic)):ToTable()) do
			slot7.SetVerticesDirty(slot7)
		end

		return false
	end

	return true
end

parseEquipCode = function(slot0)
	slot1 = {}

	if slot0 and slot0 ~= "" then
		slot1 = string.split(base64.dec(slot0), "/")
		slot1[5], slot1[6] = unpack(string.split(slot1[5], "\\"))

		if #slot1 < 6 or slot0 ~= base64.enc(table.concat({
			table.concat(underscore.first(slot1, 5), "/"),
			slot1[6]
		}, "\\")) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_illegal"))

			slot1 = {}
		end
	end

	for slot5 = 1, 6 do
		slot1[slot5] = slot1[slot5] and tonumber(slot1[slot5], 32) or 0
	end

	return slot1
end

buildEquipCode = function(slot0)
	return base64.enc(table.concat({
		table.concat(underscore.map(slot0:getAllEquipments(), function (slot0)
			return ConversionBase(32, slot0 and slot0.id or 0)
		end), "/"),
		ConversionBase(32, checkExist(slot0:GetSpWeapon(), {
			"id"
		}) or 0)
	}, "\\"))
end

buildEquipAndSpCode = function(slot0, slot1)
	return base64.enc(table.concat({
		table.concat(underscore.map(slot0, function (slot0)
			return ConversionBase(32, slot0 and slot0.id or 0)
		end), "/"),
		ConversionBase(32, checkExist(slot1, {
			"id"
		}) or 0)
	}, "\\"))
end

setDirectorSpeed = function(slot0, slot1)
	GetComponent(slot0, typeof(TimelineSpeed)):SetTimelineSpeed(slot1)
end

setDefaultZeroMetatable = function(slot0)
	return setmetatable(slot0, {
		__index = function (slot0, slot1)
			if rawget(slot0, slot1) == nil then
				slot0[slot1] = 0
			end

			return slot0[slot1]
		end
	})
end

checkABExist = function(slot0)
	if EDITOR_TOOL then
		return ResourceMgr.Inst:AssetExist(slot0)
	else
		return PathMgr.FileExists(PathMgr.getAssetBundle(slot0))
	end
end

compareNumber = function(slot0, slot1, slot2)
	return switch(slot1, {
		[">"] = function ()
			return uv1 < uv0
		end,
		[">="] = function ()
			return uv1 <= uv0
		end,
		["="] = function ()
			return uv0 == uv1
		end,
		["<"] = function ()
			return uv0 < uv1
		end,
		["<="] = function ()
			return uv0 <= uv1
		end
	})
end

ArabicToRoman = function(slot0)
	slot1 = {
		{
			1000,
			"M"
		},
		{
			900,
			"CM"
		},
		{
			500,
			"D"
		},
		{
			400,
			"CD"
		},
		{
			100,
			"C"
		},
		{
			90,
			"XC"
		},
		{
			50,
			"L"
		},
		{
			40,
			"XL"
		},
		{
			10,
			"X"
		},
		{
			9,
			"IX"
		},
		{
			5,
			"V"
		},
		{
			4,
			"IV"
		},
		{
			1,
			"I"
		}
	}

	slot2 = function(slot0, slot1)
		return select(2, slot0.gsub(slot0, slot1, ""))
	end

	slot3 = ""

	while slot0 > 0 do
		for slot7, slot8 in pairs(slot1) do
			slot9 = slot8[2]
			slot10 = slot8[1]

			while slot10 <= slot0 do
				slot3 = slot3 .. slot9
				slot0 = slot0 - slot10
			end
		end
	end

	if slot0 > 10000 then
		slot3 = "M*" .. slot2(slot3, "M") .. " " .. slot3
	end

	return slot3
end

stringInset = function(slot0, ...)
	for slot4, slot5 in ipairs({
		...
	}) do
		slot0 = string.gsub(slot0, "$" .. slot4, slot5)
	end

	return slot0
end

StringStartsWith = function(slot0, slot1)
	return string.sub(slot0, 1, string.len(slot1)) == slot1
end

GetActTimeDesc = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8)
	if slot0 then
		slot1 = false
	end

	if slot1 then
		return i18n("act_remaster_time_desc", slot2, slot3, slot4, slot5)
	else
		slot9 = slot6
		slot12 = slot9
		slot13 = slot7
		slot14 = slot8

		if slot9 == "23" and slot10 == "59" and slot11 == "59" then
			slot12 = "24"
			slot13 = "0"
			slot14 = "0"
		end

		if slot0 then
			if slot9 == "00" and slot10 == "00" and slot11 == "00" then
				return i18n("act_remaster_time_desc_with_hours_without_ch", slot2, slot3, slot4, slot5 - 1, "23", "59", "59")
			else
				return i18n("act_remaster_time_desc_with_hours_without_ch", slot2, slot3, slot4, slot5, slot9, slot10, slot11)
			end
		else
			return i18n("act_remaster_time_desc_with_hours", slot2, slot3, slot4, slot5, slot12)
		end
	end
end

addSubLayer = function(slot0, slot1, slot2, slot3, slot4)
	if slot2 then
		while slot1.parent do
			slot1 = slot1.parent
		end
	end

	slot5 = {
		parentContext = slot1,
		context = slot0,
		callback = slot3
	}

	if slot4 then
		slot5 = table.merge(slot5, slot4) or slot5
	end

	pg.m02:sendNotification(GAME.LOAD_LAYERS, slot5)
end

PackIntToString = function(slot0, slot1)
	return tostring(slot0) .. "," .. tostring(slot1)
end

UnpackIntFromString = function(slot0)
	slot1, slot2 = string.match(slot0, "(%-?%d+),(%-?%d+)")

	return tonumber(slot1), tonumber(slot2)
end

getRandomIdxByWeights = function(slot0)
	slot1 = 0

	for slot5, slot6 in ipairs(slot0) do
		slot1 = slot1 + slot6
	end

	assert(slot1 ~= 0, "总权重为0")

	slot2 = math.random(1, slot1)
	slot3 = 0

	for slot7, slot8 in ipairs(slot0) do
		if slot2 <= slot3 + slot8 then
			return slot7
		end
	end

	return #slot0
end
