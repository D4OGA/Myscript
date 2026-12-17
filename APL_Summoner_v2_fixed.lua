-- APL Summoner v2
if getgenv().AS then pcall(function() getgenv().AS.u() end) end
local P,S,U=game:GetService("Players"),game:GetService("ReplicatedStorage"),game:GetService("UserInputService")
local lp,PG=P.LocalPlayer,P.LocalPlayer:WaitForChild("PlayerGui")
local X={a=true,g=0,s={p=0,h=0,c=0},b=0}
getgenv().AS=X
function X.id(n) if setthreadidentity then pcall(setthreadidentity,n) end end
local R=S:WaitForChild("Remotes",30) if not R then return warn("no remotes") end
local SH=S:WaitForChild("Shared",30)
local function req(i) X.id(2) local k,v=pcall(require,i) X.id(8) return k and v or nil end
X.D=req(SH:WaitForChild("Defs",30)) X.M=req(SH:WaitForChild("Meta",30))
X.PD=req(S:WaitForChild("Client",30):WaitForChild("PlayerData",30)) X.CK=req(SH:WaitForChild("ServerClock",30))
function X.nw() return X.CK and X.CK.Now() or os.time() end
function X.pr() if not X.PD then return nil end local k,v=pcall(X.PD.Get) return k and v or nil end
if X.PD then pcall(X.PD.WaitUntilLoaded) end
pcall(function() R.Resync:FireServer() end) task.wait(.7)
local GL,LA,FL,OU=.3,{},{},{}
local Nt={}
function Nt.c(n,...)
 local r=R:FindFirstChild(n) if not r then return nil,"no remote" end
 if (OU[n] or 0)>os.clock() then return nil,"breaker" end
 local at=math.max(os.clock(),(LA[n] or 0)+GL) LA[n]=at if at>os.clock() then task.wait(at-os.clock()) end
 local g=table.pack(...) local k,v=pcall(function() return r:InvokeServer(table.unpack(g,1,g.n)) end)
 if k and type(v)=="table" and v.ok then FL[n]=0 return v end
 local m=(not k and tostring(v))or(type(v)=="table" and tostring(v.msg))or"no result"
 FL[n]=(FL[n] or 0)+1 if FL[n]>=5 then FL[n],OU[n]=0,os.clock()+20 end
 return nil,m
end
function Nt.f(n,...) local r=R:FindFirstChild(n) if not r then return end local g=table.pack(...) pcall(function() r:FireServer(table.unpack(g,1,g.n)) end) end
function X.bs() local o={} if not X.D then return o end local t=X.nw()
 for _,b in X.D.Banners do local k,v=pcall(X.D.BannerLive,b,t) if k and v then o[#o+1]=b end end return o end
function X.fk() local f=S:GetAttribute("FeaturedMythic") if type(f)=="string" and X.D and X.D.Chars[f] then return f end return X.D and X.D.FeaturedPool and X.D.FeaturedPool.keys[1] or nil end
function X.fr() local p=X.pr() if not(p and X.D)then return 1 end local k,v=pcall(X.D.FreeLeft,p,X.nw()) return k and tonumber(v)or 1 end
function X.sw(n)
    if not X.D then return 1.2 end
    local ok, value = pcall(X.D.SummonWait, n)
    return ok and tonumber(value) or 1.2
end
function X.ro(k) local c=X.D and X.D.Chars[k] return c and c.rarity or 0 end
function X.co(bi,n) local p=X.pr() if not(p and X.D)then return 0 end
 local k,v=pcall(X.D.SummonCost,p,n,bi) if k and tonumber(v)then return tonumber(v) end
 k,v=pcall(X.D.SummonCost,p,n) return k and tonumber(v)or 0 end
function X.cat(b) local nm=(b.name or""):lower()
 if nm:find("diamond")then return"Diamond" end if nm:find("gold")then return"Gold" end
 for _,f in{"cur","currency","costType","payType","type","kind"}do local v=b[f] if type(v)=="string"then local l=v:lower()
  if l:find("diamond")then return"Diamond" end if l:find("gold")then return"Gold" end end end
 return"Normal" end
function X.has(b, key)
    if not b then return false end

    for _, field in {"pool", "keys", "featured", "units", "list", "chars"} do
        local values = b[field]
        if type(values) == "table" then
            for _, value in values do
                if value == key then return true end
            end

            if type(values.keys) == "table" then
                for _, value in values.keys do
                    if value == key then return true end
                end
            end
        end
    end

    for _, value in b do
        if value == key then return true end
        if type(value) == "table" then
            for _, nested in value do
                if nested == key then return true end
            end
        end
    end

    return false
end
local C={b=Color3.fromRGB(14,14,17),p=Color3.fromRGB(22,22,27),l=Color3.fromRGB(42,42,50),t=Color3.fromRGB(235,235,240),d=Color3.fromRGB(140,140,152),a=Color3.fromRGB(120,190,255),k=Color3.fromRGB(90,220,140),r=Color3.fromRGB(230,110,110),m=Color3.fromRGB(250,200,90)}
local function N(c,p,t) local o=Instance.new(c) for k,v in p do o[k]=v end o.Parent=t return o end
local function of(x,y) return UDim2.fromOffset(x,y) end
local G2=N("ScreenGui",{Name="APLSummoner",IgnoreGuiInset=true,ResetOnSpawn=false,DisplayOrder=9999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},PG)
local F=N("Frame",{Size=UDim2.new(1,-20,.9,0),Position=of(10,40),BackgroundColor3=C.b,BorderSizePixel=0,ClipsDescendants=true},G2)
N("UICorner",{CornerRadius=UDim.new(0,10)},F) N("UIStroke",{Color=C.l,Thickness=1},F)
N("UISizeConstraint",{MaxSize=Vector2.new(380,800),MinSize=Vector2.new(240,240)},F)
X.G2,X.F=G2,F
local H=N("Frame",{Size=UDim2.new(1,0,0,44),BackgroundColor3=C.p,BorderSizePixel=0},F)
N("TextLabel",{Size=UDim2.new(1,-110,1,0),Position=of(12,0),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=13,TextColor3=C.t,TextXAlignment=Enum.TextXAlignment.Left,Text="APL SUMMONER"},H)
local MB=N("TextButton",{Size=of(36,32),Position=UDim2.new(1,-84,0,6),BackgroundColor3=C.l,Text="-",Font=Enum.Font.GothamBold,TextSize=15,TextColor3=C.t,BorderSizePixel=0},H)
local CB=N("TextButton",{Size=of(36,32),Position=UDim2.new(1,-44,0,6),BackgroundColor3=C.l,Text="x",Font=Enum.Font.GothamBold,TextSize=15,TextColor3=C.t,BorderSizePixel=0},H)
N("UICorner",{CornerRadius=UDim.new(0,6)},MB) N("UICorner",{CornerRadius=UDim.new(0,6)},CB)
X.H,X.MB,X.CB=H,MB,CB
local TB=N("Frame",{Size=UDim2.new(1,0,0,34),Position=of(0,44),BackgroundColor3=C.b,BorderSizePixel=0},F)
N("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),VerticalAlignment=Enum.VerticalAlignment.Center},TB)
N("UIPadding",{PaddingLeft=UDim.new(0,12)},TB)
local FT=N("Frame",{Size=UDim2.new(1,0,0,108),Position=UDim2.new(0,0,1,-108),BackgroundColor3=C.p,BorderSizePixel=0},F)
N("UIListLayout",{Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder},FT)
N("UIPadding",{PaddingTop=UDim.new(0,6),PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10)},FT)
X.LB=FT
local function page()
 local s=N("ScrollingFrame",{Size=UDim2.new(1,0,1,-186),Position=of(0,78),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=7,ScrollBarImageColor3=C.l,VerticalScrollBarInset=Enum.ScrollBarInset.ScrollBar,ElasticBehavior=Enum.ElasticBehavior.WhenScrollable},F)
 N("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},s)
 N("UIPadding",{PaddingTop=UDim.new(0,10),PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12),PaddingBottom=UDim.new(0,40)},s)
 return s end
local SP,GP=page(),page() GP.Visible=false
local function tab(txt,pg)
 local b=N("TextButton",{Size=of(84,24),BackgroundColor3=C.l,BorderSizePixel=0,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=C.t,Text=txt},TB)
 N("UICorner",{CornerRadius=UDim.new(0,5)},b)
 b.MouseButton1Click:Connect(function()
  SP.Visible=(pg==SP) GP.Visible=(pg==GP)
  b.TextColor3=C.a end)
 return b end
local tS=tab("SUMMON",SP) local tG=tab("GEMS",GP) tS.TextColor3=C.a
local function sec(s,par) N("TextLabel",{Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=10,TextColor3=C.d,TextXAlignment=Enum.TextXAlignment.Left,Text=s:upper()},par) end
local function tg(txt,dv,par)
 local r=N("Frame",{Size=UDim2.new(1,0,0,38),BackgroundColor3=C.p,BorderSizePixel=0},par)
 N("UICorner",{CornerRadius=UDim.new(0,6)},r)
 N("TextLabel",{Size=UDim2.new(1,-70,1,0),Position=of(10,0),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=12,TextColor3=C.t,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,Text=txt},r)
 local pl=N("TextButton",{Size=of(44,22),Position=UDim2.new(1,-54,.5,-11),BackgroundColor3=C.l,Text="",BorderSizePixel=0},r)
 N("UICorner",{CornerRadius=UDim.new(1,0)},pl)
 local kn=N("Frame",{Size=of(18,18),Position=of(2,2),BackgroundColor3=C.t,BorderSizePixel=0},pl)
 N("UICorner",{CornerRadius=UDim.new(1,0)},kn)
 local o={Value=dv,OnChanged=nil}
 local function pt() pl.BackgroundColor3=o.Value and C.k or C.l kn.Position=o.Value and UDim2.new(1,-20,0,2)or of(2,2) end
 pt() pl.MouseButton1Click:Connect(function() o.Value=not o.Value pt() if o.OnChanged then task.spawn(o.OnChanged,o.Value) end end)
 return o end
local function dd(txt,vals,dv,par)
 local RW,MH=48,168
 local h=N("Frame",{Size=UDim2.new(1,0,0,RW),BackgroundTransparency=1},par)
 N("TextLabel",{Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=11,TextColor3=C.d,TextXAlignment=Enum.TextXAlignment.Left,Text=txt},h)
 local bt=N("TextButton",{Size=UDim2.new(1,0,0,30),Position=of(0,18),BackgroundColor3=C.p,BorderSizePixel=0,Font=Enum.Font.Gotham,TextSize=12,TextColor3=C.t,Text=dv or"-",TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},h)
 N("UICorner",{CornerRadius=UDim.new(0,6)},bt) N("UIPadding",{PaddingLeft=UDim.new(0,10)},bt)
 local ls=N("ScrollingFrame",{Size=UDim2.new(1,0,0,0),Position=of(0,RW),BackgroundColor3=C.p,BorderSizePixel=0,ScrollBarThickness=4,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false,ZIndex=5},h)
 N("UICorner",{CornerRadius=UDim.new(0,6)},ls) N("UIListLayout",{Padding=UDim.new(0,2)},ls)
 local o={Value=nil,Values=vals,OnChanged=nil} local op=false
 local function so(v) op=v ls.Visible=v local hh=math.min(#o.Values*30+8,MH)
  h.Size=v and UDim2.new(1,0,0,RW+hh)or UDim2.new(1,0,0,RW) ls.Size=v and UDim2.new(1,0,0,hh)or UDim2.new(1,0,0,0) bt.TextColor3=v and C.a or C.t end
 local function rn() for _,c in ls:GetChildren() do if c:IsA("TextButton")then c:Destroy()end end
  for _,v in o.Values do
   local b=N("TextButton",{Size=UDim2.new(1,0,0,28),BackgroundColor3=C.p,BorderSizePixel=0,Font=Enum.Font.Gotham,TextSize=11,TextColor3=C.t,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=tostring(v.name or v)},ls)
   N("UIPadding",{PaddingLeft=UDim.new(0,8)},b)
   b.MouseButton1Click:Connect(function() o.Value=v.id or v bt.Text=tostring(v.name or v) so(false) if o.OnChanged then task.spawn(o.OnChanged,o.Value) end end)
  end end
 bt.MouseButton1Click:Connect(function() if not op then rn() end so(not op) end)
 o.Set=function(vals,lbl) o.Values=vals o.Value=vals[1] and(vals[1].id or vals[1]) bt.Text=lbl or"-" if op then rn() end return o.Value end
 return o end
local function ip(txt,ph,num,par)
 local h=N("Frame",{Size=UDim2.new(1,0,0,50),BackgroundTransparency=1},par)
 N("TextLabel",{Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=11,TextColor3=C.d,TextXAlignment=Enum.TextXAlignment.Left,Text=txt},h)
 local b=N("TextBox",{Size=UDim2.new(1,0,0,30),Position=of(0,18),BackgroundColor3=C.p,BorderSizePixel=0,Font=Enum.Font.Gotham,TextSize=12,TextColor3=C.t,TextXAlignment=Enum.TextXAlignment.Left,PlaceholderText=ph or"",PlaceholderColor3=C.d,Text=""},h)
 N("UICorner",{CornerRadius=UDim.new(0,6)},b) N("UIPadding",{PaddingLeft=UDim.new(0,10)},b)
 if num then b:GetPropertyChangedSignal("Text"):Connect(function() b.Text=b.Text:gsub("[^%d]","") end) end
 return b end
local function bt(txt,col,fn,par)
 local b=N("TextButton",{Size=UDim2.new(1,0,0,36),BackgroundColor3=col or C.l,BorderSizePixel=0,Font=Enum.Font.GothamBold,TextSize=12,TextColor3=C.t,Text=txt},par)
 N("UICorner",{CornerRadius=UDim.new(0,6)},b)
 b.MouseButton1Click:Connect(function() task.spawn(pcall,fn) end) return b end
local SL=N("TextLabel",{Size=UDim2.new(1,0,0,32),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=11,TextColor3=C.d,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,Text="booting..."},SP)
local TL=N("TextLabel",{Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=11,TextColor3=C.a,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,Text="0 pulls - 0 hits"},SP)
local ALL={}
for _,b in X.bs() do ALL[#ALL+1]={id=b.id,name=b.name,cat=X.cat(b),raw=b} end
table.sort(ALL,function(a,b) if a.cat==b.cat then return a.name<b.name end return a.cat<b.cat end)
local function listFor(cat) local o={}
 for _,b in ALL do if cat=="All"or b.cat==cat then local cst=X.co(b.id,1) local tag=cst>0 and(" - "..cst)or""
  o[#o+1]={id=b.id,name="["..b.cat:upper().."] "..b.name..tag} end end
 if #o==0 then o={{id=nil,name="no "..cat:lower().." banner live"}} end return o end
local TV={{id="none",name="None (normal spin)"}}
if X.D then local pl={} for k,c in X.D.Chars do pl[#pl+1]={id=k,name=(c.name or k).."  R"..tostring(c.rarity or 0)} end
 table.sort(pl,function(a,b)return a.name<b.name end) for i=1,math.min(#pl,600) do TV[#TV+1]=pl[i] end end
sec("Summon",SP)
X.KD=dd("Category",{{id="All",name="All"},{id="Normal",name="Normal (gems)"},{id="Gold",name="Gold"},{id="Diamond",name="Diamond"}},"All",SP)
local L0=listFor("All") X.BD=dd("Banner",L0,L0[1].name,SP) X.BD.Value=L0[1].id
X.CD=dd("Amount",{{id=1,name="x1"},{id=10,name="x10"},{id=50,name="x50"}},"x10",SP) X.CD.Value=10
X.TD=dd("Target unit",TV,"None (normal spin)",SP) X.TD.Value="none"
X.CAP=ip("Max pulls (0 = unlimited)","0",true,SP)
X.RB=ip("Keep gems","0",true,SP)
X.GT=tg("Guarantee: spin until target",true,SP)
X.UF=tg("Use free pull when ready",true,SP)
sec("Actions",SP)
X.AS=tg("Auto Summon",false,SP)
bt("FORCE next spin",C.k,function() if X.force then X.force() end end,SP)
bt("Find banner for target",C.m,function() if X.find then X.find() end end,SP)
bt("Pull Once",C.a,function() if X.pl then X.pl(1) end end,SP)
bt("Repair / Resync",C.m,function() if X.rp then X.rp() end end,SP)
sec("World Boss / Gems",GP)
local BS=N("TextLabel",{Size=UDim2.new(1,0,0,32),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=11,TextColor3=C.d,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,Text="bags opened this session: 0"},GP)
X.AC=tg("Auto Claim rewards",true,GP)
X.AF=tg("Auto World Boss fight",false,GP)
X.AO=tg("Auto open bags",false,GP)
X.IV=ip("Open interval (seconds)","2",true,GP) X.IV.Text="2"
sec("Actions",GP)
bt("Open bags now (x10)",C.a,function() if X.bag then X.bag(10) end end,GP)
bt("Fight World Boss now",C.m,function() if X.wbf then X.wbf() end end,GP)
bt("List all remotes",C.l,function()
 local n=0 for _,v in R:GetChildren() do n+=1 X.lg(v.Name.."  ["..v.ClassName.."]") end
 X.lg("total "..n,C.a) end,GP)
sec("Log",GP)
X.LB=FT
function X.lg(m,col)
 N("TextLabel",{Size=UDim2.new(1,0,0,14),BackgroundTransparency=1,Font=Enum.Font.Code,TextSize=10,TextColor3=col or C.d,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=m},FT)
 local ks={} for _,c in FT:GetChildren() do if c:IsA("TextLabel")then ks[#ks+1]=c end end
 if #ks>40 then ks[1]:Destroy() end end
function X.rs()
 local p=X.pr() local f=X.fr() local t=X.TD.Value
 SL.Text=("gems %s | free %s | target %s"):format(p and tostring(p.gems or 0)or"?",f<=0 and"READY"or(math.floor(f).."s"),(t and t~="none")and((X.D.Chars[t]and X.D.Chars[t].name)or t)or"-")
 SL.TextColor3=f<=0 and C.k or C.d
 TL.Text=("%d pulls - %d hits"):format(X.s.p,X.s.h)
 BS.Text="bags opened this session: "..X.b end
function X.wk() local w=X.TD.Value if w and w~="none" and X.D and X.D.Chars[w] then return w end return X.fk() end
X.KD.OnChanged=function(v) local l=listFor(v) X.BD.Set(l,l[1].name) X.rs() end
X.TD.OnChanged=function() X.rs() end
function X.find()
 local t=X.TD.Value if not t or t=="none"then X.lg("pick a target first",C.m)return end
 for _,b in ALL do if X.has(b.raw,t)then
  local l=listFor("All") X.KD.Set(l,"All") X.BD.Set(l,l[1].name)
  for _,e in X.BD.Values do if e.id==b.id then X.BD.Value=b.id X.lg("locked to "..b.name,C.k) return end end
  X.lg("not selectable",C.m) return end end
 X.lg("target not in any live banner",C.r) end
function X.roll(tg,mode,n,bi)
 local p=X.pr() if not p then return nil,"no profile" end
 local fr=X.UF.Value and X.fr()<=0 local am=fr and 10 or(n or 1) local co=0
 if not fr then co=X.co(bi,am) if (p.gems or 0)-co<(tonumber(X.RB.Text)or 0)then return nil,"gems" end end
 local rollMode = mode
 if fr then rollMode = nil end
 local r,e=Nt.c("Roll",am,bi,fr and"free"or nil,tg,rollMode)
 if r then X.s.c+=co
  for _,v in r.results or{} do X.s.p+=1 local nm=(X.D.Chars[v.key]and X.D.Chars[v.key].name)or v.key
   local kk,se=pcall(X.D.IsSecret,v.key)
   if(kk and se)or X.ro(v.key)>=4 then X.s.h+=1 X.lg("HIT "..tostring(nm),(kk and se)and C.m or C.k) end end end
 X.rs() return r,e end
function X.pl(n)
 if not X.D then return false end
 local tg=X.TD.Value if tg=="none"then tg=nil end
 local bi=X.BD.Value
 if bi then local b=X.D.BannerById and X.D.BannerById[bi] local k,v=pcall(X.D.BannerLive,b,X.nw())
  if not(k and v)then X.lg("banner ended",C.r) return false end end
 local r,e=X.roll(tg,"normal",n,bi)
 if not r then X.lg("fail: "..tostring(e),C.r) return false end
 if tg then for _,v in r.results or{} do if v.key==tg then
  X.lg("*** TARGET: "..tostring((X.D.Chars[tg]and X.D.Chars[tg].name)or tg),C.k) return true end end end
 task.wait(X.sw(n or 1)+.05) return false end
X.MODES={"normal","guarantee","guaranteed","force","select","target","pity","focus","choice"}
function X.force()
 local tg=X.TD.Value
 if not tg or tg=="none"then X.lg("pick a target first",C.m) return end
 local bi=X.BD.Value
 X.lg("probing force modes...",C.a)
 for _,m in X.MODES do
  local r,e=X.roll(tg,m,1,bi)
  if r then
   local hit=false for _,v in r.results or{} do if v.key==tg then hit=true end end
   if hit then X.lg("*** MODE WORKS: '"..m.."' -> forced",C.k)
    X.lg("set MODE to '"..m.."' and every spin gives it",C.k) X.FM=m return end
   X.lg("'"..m.."' accepted, no force",C.d)
  else X.lg("'"..m.."' -> "..tostring(e),C.d) end
  task.wait(.4)
 end
 X.lg("no force mode - use Guarantee",C.m) end
function X.rp() X.lg("resync...",C.m) Nt.f("Resync") task.wait(.6) if X.PD then pcall(X.PD.WaitUntilLoaded) end
 local p=X.pr() X.lg(p and("profile ok "..tostring(p.gems or 0))or"still missing",p and C.k or C.r) X.rs() end
function X.wbf() local r,e=Nt.c("WorldBoss","fight") X.lg(r and"world boss started"or("wb fail: "..tostring(e)),r and C.k or C.r) return r end
function X.bag(n) local g=0 for i=1,(n or 1) do if Nt.c("WorldBoss","openbag")then g+=1 X.b+=1 end end
 if g>0 then X.lg("opened "..g.." bag(s)",C.k) else X.lg("no bag / not in boss",C.d) end X.rs() return g end
X.AS.OnChanged=function(v)
 X.g+=1 if not v then return end local me=X.g
 task.spawn(function() local sk=0 local cap=tonumber(X.CAP.Text)or 0 local used=0
  while X.a and X.AS.Value and X.g==me do
   if cap>0 and used>=cap then X.lg("cap reached",C.m) X.AS.Value=false return end
X.MB.MouseButton1Click:Connect(function()
    mn = not mn
    X.F.Size = mn and UDim2.new(1, -20, 0, 44) or base
    SP.Visible = not mn
    GP.Visible = false
    TB.Visible = not mn
    FT.Visible = not mn
    X.MB.Text = mn and "+" or "-"
end)
   if not ok then sk+=1 if sk>=5 then task.wait(20) sk=0 end
   else sk=0 if hit and X.GT.Value then X.lg("guaranteed after "..used,C.k) X.AS.Value=false return end end
   task.wait(.15) end end) end
task.spawn(function() while X.a do
 if X.AC.Value and X.M and X.PD then pcall(function()
  local p=X.pr() if not p then return end
  X.id(2) local ok,c=pcall(X.M.Claimable,p) X.id(8) if not ok or not c then return end
  if p.offline then Nt.c("Claim","offline") end
  if c.daily or c.missions or c.milestones or c.index then local r=Nt.c("Claim","all") if r then X.lg("claimed",C.k) end end
 end)end task.wait(5) end end)
task.spawn(function() while X.a do
 if X.AF.Value then pcall(function() Nt.c("WorldBoss","fight") end) end task.wait(3) end end)
task.spawn(function() while X.a do
 if X.AO.Value then pcall(function() X.bag(5) end) end
 task.wait(math.max(1,tonumber(X.IV.Text)or 2)) end end)
task.spawn(function() while X.a do X.rs() task.wait(1) end end)
local dg,ds,sp
local base=X.F.Size
X.H.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dg,ds,sp=true,i.Position,X.F.Position end end)
U.InputChanged:Connect(function(i) if dg and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local d=i.Position-ds X.F.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y) end end)
U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dg=false end end)
local mn=false
X.MB.MouseButton1Click:Connect(function()
    mn = not mn
    X.F.Size = mn and UDim2.new(1, -20, 0, 44) or base
    SP.Visible = not mn
    GP.Visible = false
    TB.Visible = not mn
    FT.Visible = not mn
    X.MB.Text = mn and "+" or "-"
end)
function X.u() X.a=false if X.G2 then X.G2:Destroy() end getgenv().AS=nil end
X.CB.MouseButton1Click:Connect(function() X.u() end)
X.lg("ready - profile "..(X.pr()and"ok"or"MISSING"),X.pr()and C.k or C.r)
if #ALL==0 then X.lg("no live banner now",C.m) end
X.rs()
