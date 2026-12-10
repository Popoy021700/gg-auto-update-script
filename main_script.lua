function czk(Search, Write, Type) gg.setVisible(false) gg.searchNumber(Search[1][1], Type) local count = gg.getResultCount() local result = gg.getResults(count) local data = {} local base = Search[1][2] if (count > 0) then for i, v in ipairs(result) do v.isUseful = true end for k=2, #Search do local tmp = {} local offset = Search[k][2] - base local num = Search[k][1] for i, v in ipairs(result) do tmp[#tmp+1] = {} tmp[#tmp].address = v.address + offset tmp[#tmp].flags = v.flags end tmp = gg.getValues(tmp) for i, v in ipairs(tmp) do if ( tostring(v.value) ~= tostring(num) ) then result[i].isUseful = false end end end for i, v in ipairs(result) do if (v.isUseful) then data[#data+1] = v.address end end if (#data > 0) then gg.toast('Results '..#data..' Edited') local t = {} local base = Search[1][2] for i=1, #data do for k, w in ipairs(Write) do offset = w[2] - base t[#t+1] = {} t[#t].address = data[i] + offset t[#t].flags = Type t[#t].value = w[1] if (w[3] == true) then local item = {} item[#item+1] = t[#t] item[#item].freeze = true gg.addListItems(item) end end end gg.setValues(t) else return false end else return false end end
function setValues(address, flags, value) gg.setValues({[1] = {address = address, flags = flags, value = value}}) end
function split(szFullString, szSeparator) local nFindStartIndex = 1 local nSplitIndex = 1 local nSplitArray = {} while true do local nFindLastIndex = string.find(szFullString, szSeparator, nFindStartIndex) if not nFindLastIndex then nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, string.len(szFullString)) break end nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, nFindLastIndex - 1) nFindStartIndex = nFindLastIndex + string.len(szSeparator) nSplitIndex = nSplitIndex + 1 end return nSplitArray end function xgxc(szpy, qmxg) for x = 1, #(qmxg) do xgpy = szpy + qmxg[x]["offset"] xglx = qmxg[x]["type"] xgsz = qmxg[x]["value"] xgdj = qmxg[x]["freeze"] if xgdj == nil or xgdj == "" then gg.setValues({[1] = {address = xgpy, flags = xglx, value = xgsz}}) else gg.addListItems({[1] = {address = xgpy, flags = xglx, freeze = xgdj, value = xgsz}}) end xgsl = xgsl + 1 xgjg = true end end function xqmnb(qmnb) gg.clearResults() gg.setVisible(false) gg.setRanges(qmnb[1]["memory"]) gg.searchNumber(qmnb[3]["value"], qmnb[3]["type"]) if gg.getResultCount() == 0 then gg.toast(qmnb[2]["name"] .. " Failed") else gg.refineNumber(qmnb[3]["value"], qmnb[3]["type"]) gg.refineNumber(qmnb[3]["value"], qmnb[3]["type"]) gg.refineNumber(qmnb[3]["value"], qmnb[3]["type"]) xxx=gg.getResultCount() if gg.getResultCount() == 0 then gg.toast(qmnb[2]["name"] .. " Failed") else sl = gg.getResults(999999) sz = gg.getResultCount() xgsl = 0 if sz > 999999 then sz = 999999 end for i = 1, sz do pdsz = true for v = 4, #(qmnb) do if pdsz == true then pysz = {} pysz[1] = {} pysz[1].address = sl[i].address + qmnb[v]["offset"] pysz[1].flags = qmnb[v]["type"] szpy = gg.getValues(pysz) pdpd = qmnb[v]["lv"] .. ";" .. szpy[1].value szpd = split(pdpd, ";") tzszpd = szpd[1] pyszpd = szpd[2] if tzszpd == pyszpd then pdjg = true pdsz = true else pdjg = false pdsz = false end end end if pdjg == true then szpy = sl[i].address xgxc(szpy, qmxg) end end if xgjg == true then gg.toast(qmnb[2]["name"] .. "\nFound: "..xxx.." Edited: " .. xgsl .. "") else gg.toast(qmnb[2]["name"] .. " Failed") end end end gg.clearResults() end
function setvalue(address,flags,value) local tt={} tt[1]={} tt[1].address=address tt[1].flags=flags tt[1].value=value gg.setValues(tt) end
local hex = {} function patch(lib,offset,edit,type) local ranges = gg.getRangesList(lib) local xy = {} xy[1] = {} xy[1].address = ranges[1].start + offset xy[1].flags = type xy[1].value = edit gg.setValues(xy) end
local HexPatches = {}
function LASSIE(Lib,Offset,Edit,Type)
local Ranges = gg.getRangesList(Lib)
local v = {}
v[1] = {}
v[1].address = Ranges[1].start + Offset
v[1].flags = Type
v[1].value = Edit.."r"
v[1].freeze = true
gg.setValues(v)
end


function main()
A = gg.choice({
"𝐁𝐘𝐏𝐀𝐒𝐒 𝐆𝐀𝐑𝐄𝐍𝐀 𝐋𝐎𝐆𝐎",
"𝐂𝐇𝐄𝐀𝐓𝐒 𝐌𝐄𝐍𝐔",
"𝐒𝐊𝐈𝐍 𝐇𝐀𝐂𝐊𝐒",
"ᴇxɪᴛ",
}, nil, os.date("FUCK YOU CODM"))
if A == nil then else end
if A == 1 then a1()end
if A == 2 then a2()end
if A == 3 then a3()end
if A == 4 then exit()end
back = -1
end

function a1()
LASSIE("libanogs.so", 0x24D638, "h00 00 80 D2 C0 03 5F D6", 32); --fix crash
LASSIE("libanogs.so", 0x204218, "h00 00 80 D2 C0 03 5F D6", 32);--fix crash
LASSIE("libanogs.so", 0x49A140, "h00 00 80 D2 C0 03 5F D6", 32); --fix 10years 
LASSIE("libanogs.so", 0x3117C0, "h00 00 80 D2 C0 03 5F D6", 32); --fix 30d ban
LASSIE("libanogs.so", 0x404444, "h00 00 80 D2 C0 03 5F D6", 32); --fix high level ban
LASSIE("libanogs.so", 0x41BA40, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x3EB36C, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x3C89FC, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x3C33C0, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x3A9730, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x28ED80, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x4953E0, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x4E1C84, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x501210, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x30E7D8, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x44A3F0, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x497E64, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libanogs.so", 0x44BC90, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xCCD06A0, "h20 00 80 D2 C0 03 5F D6", 32); --isTutorialFinished(int type)  
LASSIE("libunity.so", 0xAFAB7AC, "h00 24 80 D2 C0 03 5F D6", 32); --GetUltraFrameRateByVendor -- [UPDATED: 2026-10-27] 0x9FDFBBC -> 0x9FDF240
LASSIE("libunity.so", 0xAFABD3C, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xAFABE4C, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xAFB3940, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xAFB1140, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xAFBFC78, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xAFBFC88, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xAFBFCB0, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xAFBFCB8, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xAFBFD74, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xAFBFD7C, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xAFBFD84, "h00 00 80 D2 C0 03 5F D6", 32);
gg.alert("𝗔𝗨𝗧𝗢 𝗕𝗬𝗣𝗔𝗦𝗦 𝗜𝗦 𝗔𝗖𝗧𝗜𝗩𝗔𝗧𝗘𝗗 𝗣𝗟𝗘𝗔𝗦𝗘 𝗗𝗢 𝗬𝗢𝗨𝗥 𝗢𝗪𝗡 𝗥𝗜𝗦𝗞 𝗟𝗢𝗩𝗘 𝗕𝗬 𝗣𝗢𝗣𝗢𝗬 𝗣𝗥𝗢 𝗠𝗢𝗗𝗗𝗘𝗥")
end

function a2()
C = gg.multiChoice({
"ꜱᴍᴏᴏᴛʜ ᴀɪᴍ ᴀᴅᴊᴜꜱᴛᴀʙʟᴇ☠️", 
"ᴡᴀʟʟʜᴀᴄᴋ 🧱🚶",
"ᴍᴀx ᴏᴜᴛʟɪɴᴇ (ꜰᴏʀ ᴠɪꜱɪᴏɴ)",
"ʜɪᴛʙᴏx 📦",
"ɴᴏ ʀᴇᴄᴏɪʟ",
"ɴᴏ ꜱᴘʀᴇᴀᴅ",
"ᴄʟᴇᴀʀ ʟᴏɢꜱ[ᴀꜰᴛᴇʀ ᴀ ɢᴀᴍᴇ]",
"ɴᴏ ꜰʟᴀꜱʜʙᴀɴɢ",
"ʟɪɢʜᴛᴡᴇɪɢʜᴛ ᴍᴏᴅ",
"ᴀᴅꜱ ᴛɪᴍᴇ ᴀᴅᴊᴜꜱᴛᴀʙʟᴇ [ʜɪɢʜ ᴠᴀʟᴜᴇ ᴍᴀᴋᴇꜱ ꜱʟᴏᴡᴇʀ]",
"ɴᴏ ꜱᴘʀɪɴᴛ ᴅᴇʟᴀʏ ꜰɪʀᴇ",
"ɴᴏ ᴄʀᴏᴜᴄʜɪɴɢ [ꜰᴏʀ ᴍᴏᴠᴇᴍᴇɴᴛ]",
"ꜰᴀꜱᴛ ʟᴏᴏᴛ",
"ᴜᴀᴠ ᴀᴅᴠᴀɴᴄᴇ",
"ʜɪɢʜ ꜰᴏᴠ [ʙʀ ᴏɴʟʏ]", 
"ʜɪɢʜ ꜰᴏᴠ [ᴍᴘ ᴏɴʟʏ]", 
"ᴀʟʟ sᴋɪɴ ᴜɴʟᴏᴄᴋᴇᴅ",
"ᴀᴄᴄᴜʀᴀᴄʏ ʜɪᴛ",
"ɴᴏ ʙʀᴇᴀᴛʜᴇ ᴀɪᴍ (sɴɪᴘᴇʀ)",
   
})
if C == nil then else
if C[1] == true then aim()end
if C[2] == true then wallhack()end
if C[3] == true then outline()end
if C[4] == true then hitbox()end
if C[5] == true then recoil()end
if C[6] == true then spreadads()end
if C[7] == true then snowboard()end
if C[8] == true then clearlogs()end
if C[9] == true then noflashbang()end
if C[10] == true then lightweight()end
if C[11] == true then nodelayfire()end
if C[12] == true then crouch()end
if C[13] == true then loot()end
if C[14] == true then uav()end
if C[15] == true then br()end
if C[16] == true then mp()end
if C[17] == true then blueprint()end
if C[18] == true then accuracy()end
if C[19] == true then breathe()end
end
end

function aim()
local aimbot = gg.prompt({"Aimbot Adjust Settings [ 1; 50 ]"}, nil, {"number"})
if aimbot == nil then
gg.toast("Cancelled")
return  -- Exit the function, do not proceed!
end

  local unity = gg.getRangesList("libunity.so")[1].start
  setValues(unity + 0x54F0E64, 4, "~A8 LDR S0, [PC,#0x8]")  ---public float GetAutoAssistAimRate(float dist, float toQuasiDist, bool isMPPVE, float aimAngle, bool gamepadInput)
  setValues(unity + 0x54F0E64 + 4, 4, "~A8 RET")
  setValues(unity + 0x54F0E64 + 8, 16, aimbot[1])

  unity = gg.getRangesList("libunity.so")[1].start
  setValues(unity + 0x54F0998, 4, "~A8 LDR S0, [PC,#0x8]")  ---public float GetAssistAimRotateTime(float dis, bool gamepadInput)
  setValues(unity + 0x54F0998 + 4, 4, "~A8 RET")
  setValues(unity + 0x54F0998 + 8, 16, aimbot[1])
  
  unity = gg.getRangesList("libunity.so")[1].start
  setValues(unity + 0x66BD5E8, 4, "~A8 LDR S0, [PC,#0x8]")  --private float GetRotateSpeed(float assistDis, float dis, float angle, float rotateTime, bool gamepadInput
  setValues(unity + 0x66BD5E8 + 4, 4, "~A8 RET")
  setValues(unity + 0x66BD5E8 + 8, 16, aimbot[1])
  
  unity = gg.getRangesList("libunity.so")[1].start
  setValues(unity + 0xD53E1EC, 4, "~A8 LDR S0, [PC,#0x8]") --public float[] get_AimAssistDis()
  setValues(unity + 0xD53E1EC + 4, 4, "~A8 RET")
  setValues(unity + 0xD53E1EC + 8, 16, aimbot[1])
  
  gg.toast("AIMBOT ADJUSTED")
end

function wallhack()
D = gg.multiChoice({
  "ON",
  "OFF",
  
   
})
if D == nil then else
if D[1] == true then d1()end
if D[2] == true then d2()end
back = -1
end
end

function d1()
LASSIE("libunity.so", 0x55655CC, "h1F 20 03 D5 E0 03 13 AA", 32);
gg.toast("Wallhack Y/B: Activated")
  end 

function d2()
LASSIE("libunity.so", 0x55655CC, "h80 00 00 36 E0 03 13 AA", 32);
gg.clearResults()
gg.toast("ᴡᴀʟʟ ʜᴀᴄᴋ ᴏꜰꜰ") 
end

function outline()
O = gg.multiChoice({
  "ON",
  "OFF",
  
   
})
if O == nil then else
if O[1] == true then o1()end
if O[2] == true then o2()end
back = -1
end
end

function o1()
so=gg.getRangesList('libunity')[1].start
 LASSIE("libunity.so", 0xB191288, "h20 00 80 D2 C0 03 5F D6", 32);  --private bool IsEffectActive() /SeeGlow
gg.clearResults()
gg.toast("✅") 
end

function o2()
LASSIE("libunity.so", 0xB191288, "hFE 0F 1E F8 F4 4F 01 A9", 32); 
gg.clearResults()
gg.toast("❌") 
end


function hitbox()
E = gg.multiChoice({
  "ON",
  "OFF",
  
   
})
if E == nil then else
if E[1] == true then e1()end
if E[2] == true then e2()end
back = -1
end
end

function e1()
so=gg.getRangesList('libunity.so')[1].start
 LASSIE("libunity.so", 0xC2BE0C8, "h20 01 80 D2 C0 03 5F D6", 32); --protected override bool SingleLineCheckPhysics(int hitType, AttackableTarget hitTarget, Collider hitCollider, Vector3 startPos, Vector3 dir, ImpactInfo impactInfo) 
gg.clearResults()
gg.toast("✅") 
end

function e2()
LASSIE("libunity.so", 0xC2BE0C8, "hFF 03 02 D1 EE 0B 00 FD", 32); 
gg.clearResults()
gg.toast("❌") 
end

function recoil() 
speed = gg.prompt({"recoil Adjustable [0 - 50]"}, nil, {"number"})
if speed and speed[1] then
so = gg.getRangesList('libunity.so')[1].start
py = 0xD535A6C  --private float GetScaleRecoil()
setValues(so + py, 32, "h4000001CC0035FD6")
setValues(so + py + 4, 32, "hC0035FD600007A44")
setValues(so + py + 8, 16, speed[1])
gg.toast("ɴᴏ ʀᴇᴄᴏɪʟ : ✅")
end
end

function clearlogs()

-- Remove specific files
local files_to_remove = {
"/data/data/com.garena.game.codm/files/tss_tmp/codm_4_2_39.dat",
"/data/data/com.garena.game.codm/files/tss_tmp/comm.dat",
"/data/data/com.garena.game.codm/files/tss_tmp/config2.xml.9d1921ad",
"/data/data/com.garena.game.codm/files/tss_tmp/config3.xml",
"/data/data/com.garena.game.codm/files/tss_tmp/mn_cache.dat",
"/data/data/com.garena.game.codm/files/tss_tmp/mrpcs_a.data",
"/data/data/com.garena.game.codm/files/tss_tmp/shellcode_1021",
"/data/data/com.garena.game.codm/files/tss_tmp/tdm_cache.dat",
"/data/data/com.garena.game.codm/files/tss_tmp/tss.ano2.dat",
"/data/data/com.garena.game.codm/files/tss_tmp/tss_cef.dat",
"/data/data/com.garena.game.codm/files/tss_tmp/tss_emu_c2.dat",
"/data/data/com.garena.game.codm/files/tss_tmp/tss_lcp.dat",
"/data/data/com.garena.game.codm/files/tss_tmp/tss_r_record.dat",
"/data/data/com.garena.game.codm/files/tss_tmp/tssmua.zip",
"/storage/emulated/0/Android/data/com.garena.game.codm/cache",
"/storage/emulated/0/tencent/Midas/Log/com.garena.game.codm",
"src/main/java/com/google/errorprone/annotations",
"src/main/java/com/google/errorprone/annotations/concurrent",
"third_party.java_src.error_prone.project.annotations.Google_internal"
}

for _, file in ipairs(files_to_remove) do
os.remove(file)
end

gg.alert("Logs cleared successfully!", "OK")
end

function noflashbang() 
F = gg.multiChoice({
  "ON",
  "OFF",
  
   
})
if F == nil then else
if F[1] == true then f1()end
if F[2] == true then f2()end
back = -1
end
end

function f1()
so=gg.getRangesList('libunity.so')[1].start
LASSIE("libunity.so", 0xA0BE2CC, "h00 2C 40 BC C0 03 5F D6", 32);  --public void get_FlashBangTimeScale(float value)
gg.toast("ɴᴏ ꜰʟᴀꜱʜʙᴀɴɢ : ✅")
end

function f2()
so=gg.getRangesList('libunity.so')[1].start
LASSIE("libunity.so", 0xA0BE2CC, "h00 24 04 BD C0 03 5F D6", 32);
gg.toast("ɴᴏ ꜰʟᴀꜱʜʙᴀɴɢ : ❌")
end

function lightweight()
speed = gg.prompt({"lightweight Adjustable [0 - 5]"}, nil, {"number"})
if speed and speed[1] then
so = gg.getRangesList('libunity.so')[1].start
py = 0x51D2BE4  --public virtual float GetWeaponMoveScale
setValues(so + py, 32, "h4000001CC0035FD6")
setValues(so + py + 4, 32, "hC0035FD600007A44")
setValues(so + py + 8, 16, speed[1])
gg.toast(" lightweight : ᴀᴄᴛɪᴠᴀᴛᴇᴅ")
   end
   end


function nodelayfire()
LASSIE("libunity.so", 0x54C9924, "h00 00 80 D2 C0 03 5F D6", 32);  --public float get_DelaySprintFire()
gg.toast(" nodelayfire : ᴀᴄᴛɪᴠᴀᴛᴇᴅ")
   end
  
function crouch()
NC = gg.multiChoice({
  "ON",
  "OFF",
  
   
})
if NC == nil then else
if NC[1] == true then nc1()end
if NC[2] == true then nc2()end
back = -1
end
end

function nc1()
so=gg.getRangesList('libunity.so')[1].start
LASSIE("libunity.so", 0x5388A4C, "h00 00 80 D2 C0 03 5F D6", 32);  --get_isCrouching
LASSIE("libunity.so", 0x53889CC, "h00 00 80 D2 C0 03 5F D6", 32);  --set_isCrouching
LASSIE("libunity.so", 0x8383A30, "h00 00 80 D2 C0 03 5F D6", 32);  --public override void StartCrouch(bool immediately, bool needPlayAnim, bool force, bool componentForce, int transType 
gg.toast("AWRIGHT")
end

function nc2()
so=gg.getRangesList('libunity.so')[1].start
LASSIE("libunity.so", 0x5388A4C, "h 00 20 53 39 C0 03 5F D6", 32);  --get_isCrouching
LASSIE("libunity.so", 0x53889CC, "h 21 00 00 12 01 20 13 39", 32);  --set_isCrouching
LASSIE("libunity.so", 0x8383A30, "h F8 5F BC A9 F6 57 01 A9", 32)
end

function loot()
so=gg.getRangesList('libunity.so')[1].start
LASSIE("libunity.so", 0x3324704, "h00 00 80 D2 C0 03 5F D6", 32);  --public float GetPickUpTime() 
gg.toast("done")
end

 
 
function uav()  
ADV = gg.multiChoice({
  "ON",
  "OFF",
  
   
})
if ADV == nil then else
if ADV[1] == true then uav1()end
if ADV[2] == true then uav2()end
back = -1
end
end

function uav1()
LASSIE("libunity.so", 0x6AE9A70, "h20 00 80 D2 C0 03 5F D6", 32); --public virtual bool get_AdvanceUAVEnabled 
gg.toast("ᴜᴀᴠ ᴀᴅᴠᴀɴᴄᴇ✅")
end

function uav2()
LASSIE("libunity.so", 0x6AE9A70, "h A1 3A 40 F9 E0 03 1F AA", 32);
gg.toast("ᴜᴀᴠ ᴀᴅᴠᴀɴᴄᴇ✅")
end

function br()
speed = gg.prompt({"High fov Adjustable [1; 150]"}, nil, {"number"})
if speed and speed[1] then
so = gg.getRangesList('libunity.so')[1].start
py = 0xC0B472C  --public float GetMaxFov_3p() 
setValues(so + py, 32, "h4000001CC0035FD6")
setValues(so + py + 4, 32, "hC0035FD600007A44")
setValues(so + py + 8, 16, speed[1])
gg.toast(" 𝙃𝙞𝙜𝙝 𝙛𝙤𝙫 : ᴀᴄᴛɪᴠᴀᴛᴇᴅ")
   end
   end
   
function mp()
speed = gg.prompt({"High fov Adjustable [1; 200]"}, nil, {"number"})
if speed and speed[1] then
so = gg.getRangesList('libunity.so')[1].start
py = 0xC0B48CC --GetMaxFov_1p
setValues(so + py, 32, "h4000001CC0035FD6")
setValues(so + py + 4, 32, "hC0035FD600007A44")
setValues(so + py + 8, 16, speed[1])
gg.toast(" 𝙃𝙞𝙜𝙝 𝙛𝙤𝙫 : ᴀᴄᴛɪᴠᴀᴛᴇᴅ")
   end
   end
  

function spreadads()
speed = gg.prompt({"Spread Adjustable [0 - 50]"}, nil, {"number"})
if speed and speed[1] then
so = gg.getRangesList('libunity.so')[1].start
py = 0xD53408C  --protected float GetRealSpreadModifier() 
setValues(so + py, 32, "h4000001CC0035FD6")
setValues(so + py + 4, 32, "hC0035FD600007A44")
setValues(so + py + 8, 16, speed[1])
gg.toast(" spead : ᴀᴄᴛɪᴠᴀᴛᴇᴅ")
   end
   end

function blueprint()
LASSIE("libunity.so", 0x97CC1D0, "h20 00 80 D2 C0 03 5F D6", 32); --isunlocked
LASSIE("libunity.so", 0x97CC228, "h20 00 80 D2 C0 03 5F D6", 32); --isblueprintweapon
LASSIE("libunity.so", 0xBD86E18, "h20 00 80 D2 C0 03 5F D6", 32); --get_BlueprintWeaponId
LASSIE("libunity.so", 0x654BC98, "h20 00 80 D2 C0 03 5F D6", 32); --OnBtnTemplateEquipClick
LASSIE("libunity.so", 0x654BDC4, "h20 00 80 D2 C0 03 5F D6", 32); --protected override void EquipWeapon
LASSIE("libunity.so", 0xC4CEC60, "h20 00 80 D2 C0 03 5F D6", 32); --private bool IsEquiped
LASSIE("libunity.so", 0x654A168, "h20 00 80 D2 C0 03 5F D6", 32);  --IsWeaponEquiped
LASSIE("libunity.so", 0x6CD85A4, "h20 00 80 D2 C0 03 5F D6", 32); --OnChangeWeaponSkinResponse
LASSIE("libunity.so", 0x861E48C, "h20 00 80 D2 C0 03 5F D6", 32); --OnBtnTemplateEquipClick
LASSIE("libunity.so", 0x653F8F4, "h20 00 80 D2 C0 03 5F D6", 32); --IsDirectPurchase
LASSIE("libunity.so", 0x653EE20, "h20 00 80 D2 C0 03 5F D6", 32); --IsShowInBag
LASSIE("libunity.so", 0xC4C0494, "h20 00 80 D2 C0 03 5F D6", 32); --private void OnBtnQuickEquipClick
LASSIE("libunity.so", 0xC4C0634, "h20 00 80 D2 C0 03 5F D6", 32); --OnQuickEquipWeapon
LASSIE("libunity.so", 0xC4C1C20, "h20 00 80 D2 C0 03 5F D6", 32); --OnBtnShowInLobby
LASSIE("libunity.so", 0x6567DA8, "h20 00 80 D2 C0 03 5F D6", 32); --private bool IsEquiped(BlueprintWeaponInfo
LASSIE("libunity.so", 0x6569C80, "h20 00 80 D2 C0 03 5F D6", 32); --private void OnBtnEquipClick
LASSIE("libunity.so", 0x65692FC, "h20 00 80 D2 C0 03 5F D6", 32); --private void RefreshBtnUI(bool isEquipped)
LASSIE("libunity.so", 0x7FB3870, "h20 00 80 D2 C0 03 5F D6", 32); --public bool get_IsUnlocked
LASSIE("libunity.so", 0x7FB3878, "h20 00 80 D2 C0 03 5F D6", 32); --public bool set_IsUnlocked
LASSIE("libunity.so", 0x653E84C, "h20 00 80 D2 C0 03 5F D6", 32); --public void SetSwitchData(uint switchBlueprintWeaponId
LASSIE("libunity.so", 0xA1663A4, "h20 00 80 D2 C0 03 5F D6", 32); --protected virtual void RefreshView(bool resetFlowTable = false, bool bRefreshWeaponProperty = false) { }
LASSIE("libunity.so", 0xC4C6400, "h20 00 80 D2 C0 03 5F D6", 32); --protected override bool ShowBtnEquipBestSkin
LASSIE("libunity.so", 0xA16A8E4, "h20 00 80 D2 C0 03 5F D6", 32); --private bool IsAllUnlock() { }
LASSIE("libunity.so", 0x861E1FC, "h20 00 80 D2 C0 03 5F D6", 32); --private bool IsEnableModify(bool bTip) { }
LASSIE("libunity.so", 0xA033D50, "h20 00 80 D2 C0 03 5F D6", 32); --private void ReqEquip(uint blueprintWeaponId) { }
LASSIE("libunity.so", 0x85D3488, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0x668BFB8, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0x6685A88, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0x668C0B8, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0x6683AC0, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0x668C1C4, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0x668C424, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xBA8B138, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xBA8D2A4, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0x65692FC, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0x656D058, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0x6568650, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0x6568044, "h20 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xC4CEDF0, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xC4CEEFC, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xC4CF03C, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xC4CDC70, "h00 00 80 D2 C0 03 5F D6", 32);
LASSIE("libunity.so", 0xC4CF324, "h00 00 80 D2 C0 03 5F D6", 32);
gg.toast("Done enjoy")
end   

function a3()
SKIN = gg.multiChoice({
"AK117 MEMENTO☠️", 
"ELECTRON LOCUS",
"KRM GLORIOUS BLAZE",
"KRM RED FISSURE",
"CHEESEBLADE ACHIKODIS",
"DLQ RED ACTION",
"TUNDRA CRIMSON JAW",
})
if SKIN == nil then else
if SKIN[1] == true then memento()end
if SKIN[2] == true then electron()end
if SKIN[3] == true then glorious()end
if SKIN[4] == true then krmredfissure()end
if SKIN[5] == true then achikodis()end
if SKIN[6] == true then dlqred()end
if SKIN[7] == true then crimson()end
end
end


function memento()
gg.setRanges(32)
ck1 = {{10106001, 0}, {19, -0x10}}
 ck2 = {{100715, 0x4}, {10106173, 0x8}}
 czk(ck1, ck2, 4) 
 ck1 = {{10106201, 0}, {19, -0x10}}
 ck2 = {{100715, 0x4}, {10106173, 0x8}}
 czk(ck1, ck2, 4)
 ck1 = {{10106001, 0}, {851968, -0x14}}
 ck2 = {{400015, -0xC}, {300199, -0x8}, {7168, -0x14}}
 czk(ck1, ck2, 4)
gg.clearResults()
 gg.toast("Done enjoy")
 end  
  
function electron()
gg.setRanges(32)
 ck1 = {{10208001, 0}, {1036, -0x10}}
 ck2 = {{100128, 0x4}, {10208077, 0x8}}
 czk(ck1, ck2, 4)
 ck1 = {{10208001, 0}, {28, -0x10}}
 ck2 = {{0, -0xC}, {300101, -0x8}, {0, -0x14}}
 czk(ck1, ck2, 4)
gg.clearResults()
gg.toast("done")
end

function glorious()
 ck1 = {{10508002, 0}, {4108, -0x10}}
 ck2 = {{100322, 0x4}, {10508044, 0x8}}
 czk(ck1, ck2, 4) 
 ck1 = {{10508201, 0}, {4108, -0x10}}
 ck2 = {{100322, 0x4}, {10508044, 0x8}}
 czk(ck1, ck2, 4)
 ck1 = {{10508002, 0}, {851968, -0x14}}
 ck2 = {{0, -0xC}, {300128, -0x8}, {327680, -0x14}}
 czk(ck1, ck2, 4)
 gg.clearResults()
 gg.toast("Done enjoy")
 end   

 function krmredfissure()
gg.setRanges(32)
ck1 = {{10508002, 0}, {4108, -0x10}}
ck2 = {{109731, 0x4}, {10508083, 0x8}}
czk(ck1, ck2, 4)

ck1 = {{10508002, 0}, {4108, -0x10}}
ck2 = {{109731, 0x4}, {10508083, 0x8}}
czk(ck1, ck2, 4)

ck1 = {{10508002, 0}, {43, -0x10}}
ck2 = {{0, -0xC}, {300303, -0x8}, {0, -0x14}}
czk(ck1, ck2, 4)
 gg.clearResults()
 gg.toast("Done enjoy")
 end   

function achikodis()
gg.setRanges(32)
ck1 = {{10424001, 0}, {2077, -0x10}}
ck2 = {{100350, 0x4}, {10424002, 0x8}}
czk(ck1, ck2, 4)

ck1 = {{10424001, 0}, {2077, -0x10}}
ck2 = {{100350, 0x4}, {10424002, 0x8}}
czk(ck1, ck2, 4)

ck1 = {{0, 0}, {0, -0x10}}
ck2 = {{400009, -0xC}, {500057, -0x8}, {500058, -0x8}, {2, -0x14}}
czk(ck1, ck2, 4)

gg.clearResults()
gg.toast("Done enjoy")
end   

function dlqred()
gg.setRanges(32)
ck1 = {{10207001, 0}, {1035, -0x10}}
ck2 = {{10663, 0x4}, {10207011, 0x8}}
czk(ck1, ck2, 4)

ck1 = {{10207001, 0}, {1035, -0x10}}
ck2 = {{10663, 0x4}, {10207011, 0x8}}
czk(ck1, ck2, 4)

ck1 = {{0, 0}, {0, -0x10}}
ck2 = {{0, -0xC}, {0, -0x8}, {0, -0x14}}
czk(ck1, ck2, 4)
gg.clearResults()
gg.toast("Done enjoy")
end
 
function crimson()
gg.setRanges(32)
ck1 = {{10216001, 0}, {1044, -0x10}}
ck2 = {{100893, 0x4}, {10216002, 0x8}}
czk(ck1, ck2, 4)

ck1 = {{10216001, 0}, {1044, -0x10}}
ck2 = {{100893, 0x4}, {10216002, 0x8}}
czk(ck1, ck2, 4)

ck1 = {{0, 0}, {0, -0x10}}
ck2 = {{0, -0xC}, {300232, -0x8}, {0, -0x14}}
czk(ck1, ck2, 4)
gg.toast("Done enjoy")
end

function accuracy()
speed = gg.prompt({"accuracy Adjustable [0 - 1000]"}, nil, {"number"})
if speed and speed[1] then
so = gg.getRangesList('libunity.so')[1].start
py = 0xD52F190  --public float GetDistanceAccuracy(float dist) { }
setValues(so + py, 32, "h4000001CC0035FD6")
setValues(so + py + 4, 32, "hC0035FD600007A44")
setValues(so + py + 8, 16, speed[1])
gg.toast(" ᴀᴄᴛɪᴠᴀᴛᴇᴅ")
end
end

function breathe()
speed = gg.prompt({"Breathe Adjustable [0 - 1000]"}, nil, {"number"})
if speed and speed[1] then
so = gg.getRangesList('libunity.so')[1].start
py = 0xD5381F0  --public float get_AimmingBreatheCountDown() { }
setValues(so + py, 32, "h4000001CC0035FD6")
setValues(so + py + 4, 32, "hC0035FD600007A44")
setValues(so + py + 8, 16, speed[1])
gg.toast(" ᴀᴄᴛɪᴠᴀᴛᴇᴅ")
end
end
 
while true do
    if gg.isVisible(true) then
        back = 1
        gg.setVisible(false)
    end
    if back == 1 then
        main()
    elseif back == -2 then
        break
    end
end
