-- jx_animal_tracker | VISE 0.9.8 | F8 toggles the scanner
local N,ui=vise.native.call,vise.ui
local RANGE=60
-- Animal catalog adapted from CompletionistVI v1.6.0 by bigFloofster.
--[=[
MIT License

Copyright (c) 2026 bigFloofster

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
]=]
local names,family,special={},{},{}
local function animal(id,base,name,rare)
    names[id],family[id],special[id]=name,base,rare
end
animal(0x5822a301, "alligator", "Albino American Alligator", true)
animal(0xdf411a45, "alligator", "American Alligator")
animal(0x5c82f34c, "alligator", "Unique Golf Course Alligator", true)
animal(0x62c90b38, "alligator", "Unique Swamp Alligator", true)
animal(0x73fc7c74, "anhinga", "American Anhinga")
animal(0xa99ef737, "armadillo", "Nine-Banded Armadillo")
animal(0xcb49e3be, "bat", "Big Brown Bat")
animal(0x165901f7, "bear", "American Black Bear")
animal(0x151d06a0, "bear", "Unique Black Bear", true)
animal(0x3583dd57, "boar", "Spotted Wild Boar", true)
animal(0x9cffb50a, "boar", "Unique Wild Boar", true)
animal(0x367d1200, "boar", "Wild Boar")
animal(0xa7efba2b, "bobcat", "Leonida Black Bobcat", true)
animal(0xa21653a7, "bobcat", "Leonida Bobcat")
animal(0x00b907d4, "caiman", "Albino Spectacled Caiman", true)
animal(0xd168511d, "caiman", "Spectacled Caiman")
animal(0x0266fdf6, "caracara", "Crested Caracara")
animal(0x1543a59f, "cardinal", "Northern Cardinal")
animal(0xbcb3feb3, "carp", "Koi")
animal(0x81b93766, "cat", "American Shorthair")
animal(0xfb4df66c, "cat", "Baby Bonnet Cat")
animal(0x4ad63e19, "cat", "Balinese")
animal(0x07cc8fb1, "cat", "Bengal")
animal(0x33bcc265, "cat", "Bombay")
animal(0x8491d7e5, "cat", "Calico")
animal(0x85e2c0e2, "cat", "Cream Longhair")
animal(0x00d46bcb, "cat", "Ginger Tabby")
animal(0xd64bc5c6, "cat", "Mackerel Tabby")
animal(0x21e97bc5, "cat", "Patriot Cat")
animal(0xfd3719c8, "cat", "Persian")
animal(0xcda001f1, "cat", "Red Tabby")
animal(0xe9d5a97a, "cat", "Russian Blue")
animal(0x1bb6d54c, "cat", "Striped Tabby")
animal(0x3a399858, "cattle", "Holstein Cattle")
animal(0xcaca9025, "chickadee", "Black-Capped Chickadee")
animal(0x07cea999, "chicken", "Cubalaya Chicken")
animal(0xfc21c64e, "chicken", "Cubalaya Chicken")
animal(0xc412574d, "chicken", "Leghorn Chicken")
animal(0xd0b25953, "chimpanzee", "Western Chimpanzee")
animal(0x444188b1, "cockatoo", "Yellow-Crested Cockatoo")
animal(0x35837f52, "cormorant", "Double-Crested Cormorant")
animal(0xee9f2447, "coyote", "Northern Black Coyote", true)
animal(0xe084c821, "coyote", "Northern Coyote")
animal(0xc3eab4fd, "coyote", "Northern Silver Coyote", true)
animal(0xc038cabb, "coyote", "Unique Coyote", true)
animal(0x2deb48ec, "crab", "Blue Land Crab")
animal(0x9d60cdcb, "crab", "Karkinos")
animal(0x1d0911a5, "crab", "Leonida Stone Crab")
animal(0x19156725, "crane", "Whooping Crane")
animal(0x8c58fbc2, "crocodile", "American Crocodile")
animal(0x3627b478, "crocodile", "American Crocodile")
animal(0xd54dbad6, "crocodile", "Mutated American Crocodile")
animal(0x3c1dae67, "crocodile", "Unique Crocodile", true)
animal(0x5596ec3d, "crow", "American Crow")
animal(0x46f4d7cf, "damselfish", "Yellowtail Damselfish")
animal(0x46c560e0, "deer", "Piebald Whitetail Buck", true)
animal(0x6e8f7845, "deer", "Unique Buck", true)
animal(0x007e2424, "deer", "Whitetail Deer")
animal(0x39f29f10, "deer", "Whitetail Deer")
animal(0x5bacfb3d, "deer", "Whitetail Deer")
animal(0xc5fbfcaf, "dog", "Alien Frenchie")
animal(0x66deba3e, "dog", "American Foxhound")
animal(0x0ab89353, "dog", "American Pit Bull Terrier")
animal(0x462e72d1, "dog", "Australian Shepherd")
animal(0x951a7ccf, "dog", "Belgian Malinois")
animal(0xe279a358, "dog", "Bob-cut Maltese")
animal(0xa05d2912, "dog", "Border Collie")
animal(0x70a85a94, "dog", "Boxer")
animal(0x1da0f549, "dog", "Cartoon Labrador")
animal(0x0724cbb5, "dog", "Catahoula Cur")
animal(0x777b2590, "dog", "Chihuahua")
animal(0xfd510874, "dog", "Diva Poodle")
animal(0xf314ad72, "dog", "Doberman Pinscher")
animal(0x34d1110d, "dog", "Festive Poodle")
animal(0x10ec6eed, "dog", "French Bulldog")
animal(0x87c6b9bb, "dog", "German Shepherd")
animal(0x39ec6d4a, "dog", "Gertrude")
animal(0x2cc8014b, "dog", "Gloriana Dog")
animal(0x3a230028, "dog", "Labrador Retriever")
animal(0xeeb34a87, "dog", "Maltese Dog")
animal(0xf0c99c40, "dog", "Police Poodle")
animal(0xde1af919, "dog", "Rainbow Poodle")
animal(0xe3a5015b, "dog", "Ride 'em Chihuahua")
animal(0x2e21307c, "dog", "Rottweiler")
animal(0x1c9b6a91, "dog", "Standard Poodle")
animal(0x5974ddb3, "dog", "Yorkshire Terrier")
animal(0x404c5502, "dolphin", "Dolphins")
animal(0x9cdf771f, "dolphin", "Short-Beaked Common Dolphin")
animal(0x251bb470, "duck", "American Pekin Duck")
animal(0xe8227060, "duck", "Mosaic Mottled Duck", true)
animal(0x6d96dc11, "duck", "Mottled Duck")
animal(0xde6b234d, "duck", "Mutated Mottled Duck")
animal(0x70032674, "eagle", "Bald Eagle")
animal(0x7c7681e7, "eagle", "Golden Eagle")
animal(0x1f5018c9, "egret", "Great Egret")
animal(0x5b723672, "falcon", "Peregrine Falcon")
animal(0x29b9dfd5, "finch", "American Goldfinch")
animal(0x9c1fd4cc, "finch", "House Finch")
animal(0x250b3f7a, "flamingo", "American Flamingo")
animal(0x71165689, "fox", "Black Fox", true)
animal(0x65d7cc8d, "fox", "Golden Fox", true)
animal(0x8431ef2c, "fox", "Gray Fox")
animal(0xcde64dea, "fox", "Red Fox")
animal(0xfdc10b19, "fox", "Unique White Fox", true)
animal(0xc1717516, "frigatebird", "Magnificent Frigatebird")
animal(0x413e3af9, "frog", "American Bullfrog")
animal(0xba294a22, "frog", "Green Tree Frog")
animal(0xf0c86a2b, "frog", "Southern Leopard Frog")
animal(0xdaa2f025, "gallinule", "Purple Gallinule")
animal(0xa6ed44da, "gannet", "Northern Gannet")
animal(0x8daa9fe7, "goat", "Alpine Goat")
animal(0xa986d6ec, "goose", "Canada Goose")
animal(0xe799f1ce, "grouper", "Atlantic Goliath Grouper")
animal(0xd191726a, "hawk", "Red-Shouldered Hawk")
animal(0x9107c3c0, "hawk", "Red-Tailed Hawk")
animal(0xc76702d8, "heron", "Great Blue Heron")
animal(0x5bf9f6cf, "heron", "Tricolored Heron")
animal(0xcabe972f, "horse", "American Quarter Horse")
animal(0xd2bb603f, "ibis", "American White Ibis")
animal(0x4ec70a32, "ibis", "Glossy Ibis")
animal(0x51a7ec17, "iguana", "Blue Axanthic Iguana", true)
animal(0x4800420d, "iguana", "Green Iguana")
animal(0xb3667cdd, "iguana", "Green Iguana")
animal(0x7f371b8d, "iguana", "Juvenile Green Iguana")
animal(0x37b83a0a, "jay", "Blue Jay")
animal(0xc9216f81, "jay", "Scrub Jay")
animal(0xc8120fbc, "jellyfish", "Moon Jellyfish")
animal(0x7e11fcbc, "killdeer", "Killdeer")
animal(0x7a8b913f, "loon", "Common Loon")
animal(0xeb64c942, "macaque", "Rhesus Macaque")
animal(0x90823389, "manatee", "Manatee")
animal(0x9c02e9f5, "mockingbird", "Northern Mockingbird")
animal(0x8f654394, "monitor", "Nile Monitor")
animal(0xef2c47e1, "monkey", "White-Headed Capuchin")
animal(0x6d1ffbe3, "mouse", "House Mouse")
animal(0xca90372f, "muskrat", "Round-Tailed Muskrat")
animal(0x21d94d34, "nutria", "Nutria")
animal(0xac3d0087, "opossum", "Gloriana Opossum")
animal(0x70d0e1ad, "orca", "Orca")
animal(0xcb9e409a, "oriole", "New World Oriole")
animal(0xd70829b9, "oriole", "Orchard Oriole")
animal(0x9f93fe80, "oriole", "Spot-Breasted Oriole")
animal(0x8d4ec948, "osprey", "Western Osprey")
animal(0x62ac7c3d, "otter", "North American River Otter")
animal(0xe5764c5d, "otter", "White River Otter", true)
animal(0xf50c5205, "owl", "American Barn Owl")
animal(0xcd829785, "owl", "Eastern Great Horned Owl")
animal(0x0b50cead, "panther", "Leonida Black Panther", true)
animal(0x246aeef1, "panther", "Leonida Panther")
animal(0x71d3bbd3, "panther", "Unique Panther", true)
animal(0xfbafeb0d, "parakeet", "Monk Parakeet")
animal(0x574144c5, "parrot", "Blue-and-Yellow Macaw")
animal(0x6b0d5e1b, "parrot", "Red-Crowned Parrot")
animal(0xb0cd019e, "parrot", "Scarlet Macaw")
animal(0x0ff0f509, "peafowl", "Indian Peacock")
animal(0x31043138, "peafowl", "Indian Peacock")
animal(0xa25587d6, "pelican", "American White Pelican")
animal(0x23703141, "pelican", "Eastern Brown Pelican")
animal(0xd2281996, "pelican", "Mutated Eastern Brown Pelican")
animal(0x5a1374b0, "pig", "American Yorkshire Pig")
animal(0x79f5bf4a, "pig", "Pretty Pig")
animal(0x333ad4e7, "pigeon", "Rock Pigeon")
animal(0xdf47f33b, "polarbear", "Polar Bear")
animal(0x355331fa, "rabbit", "Eastern Cottontail Rabbit")
animal(0x3aa89429, "rabbit", "Marsh Rabbit")
animal(0x88af0c2e, "rabbit", "Soot-Spotted Cottontail Rabbit", true)
animal(0x4a86d088, "raccoon", "Northern Albino Raccoon", true)
animal(0x83fdec2b, "raccoon", "Northern Raccoon")
animal(0xc28c0d30, "raccoon", "Snowbird Raccoon")
animal(0x2ca149b5, "raccoon", "Star-Spangled Raccoon")
animal(0x3c0a41cc, "rat", "Brown Rat")
animal(0x9c7fc79a, "ray", "Giant Oceanic Manta Ray")
animal(0xcee70e5d, "ray", "Spotted Eagle Ray")
animal(0xf2913183, "robin", "American Robin")
animal(0xc0705a06, "sanderling", "Sanderling")
animal(0xe054f679, "sandpiper", "Spotted Sandpiper")
animal(0x0b5affda, "seagull", "Herring Gull")
animal(0x4f586774, "seagull", "Laughing Gull")
animal(0xaabfb011, "seagull", "Mutated American Herring Gull")
animal(0xc67a7afc, "shark", "Blacktip Shark")
animal(0x1532cfac, "shark", "Bull Shark")
animal(0x4f2851c2, "shark", "Great Hammerhead Shark")
animal(0x26e9ec5b, "shark", "Nurse Shark")
animal(0x50e64db9, "shark", "Tiger Shark")
animal(0x5d5a09a6, "sheep", "Gulf Coast Sheep")
animal(0xb3d54f69, "sheep", "Gulf Coast Sheep")
animal(0x615b0213, "skunk", "Eastern Spotted Skunk")
animal(0xe409b818, "snake", "Burmese Python")
animal(0x4ac7e236, "snake", "Corn Snake")
animal(0xbdca9b8c, "snake", "Eastern Coral Snake")
animal(0x9ad2d0c6, "snake", "Eastern Diamondback Rattlesnake")
animal(0x5f35f70b, "snake", "Leonida Cottonmouth Snake")
animal(0x8a1f42bf, "snake", "Leonida Kingsnake")
animal(0x8b81e831, "sparrow", "House Sparrow")
animal(0xb38b403f, "spoonbill", "Roseate Spoonbill")
animal(0x420acb0e, "squirrel", "Eastern Gray Squirrel")
animal(0xe4dc33ca, "stingray", "Atlantic Stingray")
animal(0x5ea27276, "stork", "Wood Stork")
animal(0xa32f6045, "swan", "Trumpeter Swan")
animal(0xe992ee83, "tern", "Caspian Tern")
animal(0x83d91ead, "tiger", "Bengal Tiger")
animal(0x2d7f701d, "toad", "Cane Toad")
animal(0x44f307a3, "toad", "Southern Toad")
animal(0xcf5fb808, "tortoise", "Gopher Tortoise")
animal(0xe9712689, "turkey", "Leonida Wild Hen")
animal(0x55734002, "turkey", "Leonida Wild Tom")
animal(0x2e92cfed, "turkey", "Leonida Wild Turkey")
animal(0x3161f5be, "turkey", "Leonida Wild White Tom", true)
animal(0x5587611d, "turtle", "Box Turtle")
animal(0xf3a27289, "turtle", "Green Sea Turtle")
animal(0xf744c689, "turtle", "Gulf Coast Box Turtle", true)
animal(0xe41ea0bc, "turtle", "Snapping Turtle")
animal(0x6c94f124, "turtle", "Softshell Turtle")
animal(0x82536152, "vulture", "Black Vulture")
animal(0x2b8cb794, "vulture", "Turkey Vulture")
animal(0x8951565d, "whale", "Humpback Whale")
animal(0x86e79b81, "woodpecker", "Red-Bellied Woodpecker")
animal(0x0032ec29, "woodpecker", "Red-Cockaded Woodpecker")
local function log(s) vise.log("JXAT | "..s) end
local enabled,elapsed,scanIn,angle=false,0,0,0
local points,focus,background={},nil,{}
local lockedHandle,zeroDown=nil,false
local px,py,pz=0,0,0
local status="Scanning"
local first=true
local filters={"all"}
local others={}
for _,base in pairs(family) do
    if not table.find(filters,base) and not table.find(others,base) then table.insert(others,base) end
end
table.sort(others)
for _,base in ipairs(others) do table.insert(filters,base) end
local titles={all="All Animals",polarbear="Polar Bear",frigatebird="Frigatebird"}
local current=table.find(filters,vise.storage.get("animal_filter") or "all") or 1
local function title()
    local key=filters[current]
    return titles[key] or key:sub(1,1):upper()..key:sub(2)
end
local direction,repeatIn,saveIn=0,0,0
local function keys(dt)
    local down=vise.input.is_key_down
    local plus=down(0xBB) or down(0x6B)
    local minus=down(0xBD) or down(0x6D)
    local dir=if plus==minus then 0 elseif plus then 1 else -1
    repeatIn-=dt
    if dir~=0 and (direction~=dir or repeatIn<=0) then
        repeatIn=if direction==dir then 0.12 else 0.48
        current=(current-1+dir)%#filters+1
        scanIn=0
        lockedHandle=nil
        points,focus,background={},nil,{}
        saveIn=0.25
    end
    direction=dir
    local pressed=down(0x30) or down(0x60)
    if pressed and not zeroDown and focus then
        if lockedHandle then
            lockedHandle=nil
            log("Target unlocked")
        else
            lockedHandle=focus.handle
            if focus.name=="Wildlife" then
                local id=if type(focus.id)=="number" then string.format("0x%08X",focus.id) else "unknown"
                log(string.format("Target locked | Wildlife | ID %s | model %s | %.1f m",id,tostring(focus.model),focus.d))
            else
                log("Target locked | "..focus.name)
            end
        end
    end
    zeroDown=pressed
end
local tau=2*math.pi
local sweep=0
local lastHits={}
local soundLogged=false
local function advance(dt)
    local arc=dt*0.35*tau
    local start=sweep
    sweep=(sweep+arc)%tau
    if filters[current]=="all" then return end
    local co,si=math.cos(angle),math.sin(angle)
    local sound=nil
    for _,v in ipairs(points) do
        local dx,dy=v.x-px,v.y-py
        local bearing=math.atan2(dx*co+dy*si,dy*co-dx*si)
        local travel=(bearing-start)%tau
        if travel<arc and elapsed-(lastHits[v.handle] or -2)>0.35 then
            lastHits[v.handle]=elapsed
            sound=if special[v.id] then "rare" else sound or "ping"
        end
    end
    if sweep<start then
        for key,t in pairs(lastHits) do if elapsed-t>0.35 then lastHits[key]=nil end end
    end
    if sound then
        local success,value=pcall(vise.audio.play,"jx_animal_tracker/"..sound..".wav")
        if not soundLogged then log("sweep audio "..tostring(success).." "..tostring(value)) soundLogged=true end
    end
end
local function valid(h)
    return vise.native.handle_valid(h) and N("ENTITY::DOES_ENTITY_EXIST","h->b",h)
end
local dangerousFamilies={crocodile=true,alligator=true,caiman=true,snake=true}
local function isDangerous(h,id)
    if dangerousFamilies[family[id]] then return true end
    local ok,flag=pcall(N,"ENTITY::_GET_IS_DANGEROUS_ANIMAL","h->b",h)
    return ok and flag==true
end
-- Some live discovery IDs differ from the collection IDs. Keep recognized variants.
local modelIds={}
local function registerModel(model,id)
    modelIds[vise.mm3_64("crr_"..model):lower()]=id
end
for i=0,2 do
    registerModel("crocodile_american_m_0"..i,0x3627b478)
    registerModel("alligator_american_m_0"..i,0xdf411a45)
end
registerModel("crocodile_mutated_m_00",0xd54dbad6)
registerModel("crocodile_legendary_m_00",0x3c1dae67)
registerModel("caiman_spectacled_m_00",0xd168511d)
local function resolveId(h,id)
    if family[id] then return id end
    local model=N("ENTITY::GET_ENTITY_MODEL","h->u64",h)
    return (type(model)=="string" and modelIds[model:lower()]) or id, model
end
local function nearby(p)
    -- VISE 1.0.2.1 nearby lists use a header followed by 16-byte handles.
    local out=buffer.create(2048)
    N("PED::GET_PED_NEARBY_PEDS","h,buf,i32->",p,out,-1)
    local a=buffer.readu32(out,0)+buffer.readu32(out,4)*4294967296
    if a==0 then return {} end
    if a<65536 or a>=2^47 then return nil end
    local hdr=vise.memory.read(a,40)
    if not hdr then return nil end
    local n=buffer.readu32(hdr,8)
    if n==0 then return {} end
    if n>256 or buffer.readu32(hdr,16)~=16 then return nil end
    local data=vise.memory.read(a+40,n*16)
    if not data or buffer.len(data)<n*16 then return nil end
    local handles={}
    for i=0,n-1 do
        handles[buffer.readstring(data,i*16,16)]=true
    end
    return handles
end
-- Some nearby lists drop an animal immediately on death. Recheck previously
-- seen handles, retaining only valid, in-range bodies, never stale positions.
local tracked={}
local function scan(p)
    local handles=nearby(p)
    if not handles then return nil end
    for h in pairs(tracked) do
        if handles[h]==nil then handles[h]=false end
    end
    local list,dim,nextTracked={},{},{}
    local t,t2=buffer.create(32),buffer.create(32)
    for h,listed in pairs(handles) do
        if h~=p and valid(h) and N("ENTITY::GET_IS_ANIMAL","h->b",h) then
            local dead=N("ENTITY::IS_ENTITY_DEAD","h->b",h)
            if not listed and not dead then continue end
            local x,y,z=N("ENTITY::GET_ENTITY_COORDS","h,b->v3",h,true)
            local dist=math.sqrt((x-px)^2+(y-py)^2)
            if dist<=RANGE and z>=pz-10 and z<=pz+5 then
                if dead and h==lockedHandle then lockedHandle=nil end
                local id=if dead and tracked[h] then tracked[h] else N("PLAYER::GET_DISCOVERABLE_NAME_HASH_AND_TYPE_FOR_ENTITY","h,buf,buf->u32",h,t,t2)
                local model
                id,model=resolveId(h,id)
                nextTracked[h]=id
                if dead then
                    -- Keep the handle so a dropped carcass can reappear.
                    if dist<=4 and (N("ENTITY::IS_ENTITY_ATTACHED_TO_ENTITY","h,h->b",h,p)
                        or h==N("PED::_GET_FIRST_ENTITY_PED_IS_CARRYING","h->h",p)
                        or h==N("ENTITY::_GET_ENTITY_ATTACHED_TO_PED_LEFT_HAND","h->h",p)
                        or h==N("ENTITY::_GET_ENTITY_ATTACHED_TO_PED_RIGHT_HAND","h->h",p)) then
                        continue
                    end
                    table.insert(dim,{x=x,y=y,dead=true,small=filters[current]~="all" and family[id]~=filters[current]})
                    continue
                end
                local danger=isDangerous(h,id)
                if filters[current]~="all" and family[id]~=filters[current] then
                    table.insert(dim,{x=x,y=y,danger=danger,unknown=names[id]==nil})
                    continue
                end
                local rank=if special[id] then 1 else 0
                table.insert(list,{danger=danger,handle=h,x=x,y=y,d=dist,id=id,model=model,rank=rank,name=names[id] or "Wildlife"})
            end
        end
    end
    tracked=nextTracked
    table.sort(list,function(u,v)
        if u.rank==v.rank then return u.d>v.d end
        return u.rank<v.rank
    end)
    return list,dim
end
local function dotRadius(v,selected)
    return if v.danger or v.rank>0 or selected then 4.5 else 3.2
end

-- Only matching contacts are in points. The dim background layer cannot take focus.
local function selectContact()
    local co,si=math.cos(angle),math.sin(angle)
    local kept,hit=nil,nil
    local best=math.huge
    for _,v in ipairs(points) do
        if lockedHandle and v.handle==lockedHandle then
            focus=v
            return
        end
        if focus and v.handle==focus.handle then kept=v end
        local dx,dy=v.x-px,v.y-py
        local right=(dx*co+dy*si)*110/RANGE
        local ahead=(dy*co-dx*si)*110/RANGE
        local off=math.abs(right)
        if ahead>0 and off<=dotRadius(v,false) and
            (off<best or (off==best and hit and v.d<hit.d)) then
            hit,best=v,off
        end
    end
    lockedHandle=nil
    focus=hit or kept or points[#points]
end

-- Some map transitions suspend game ticks while the overlay keeps rendering.
local lastGameplay=-math.huge
local function step(dt)
    if vise.input.just_pressed("F8") then
        enabled=not enabled
        tracked={}
        scanIn=0
        lockedHandle=nil
        points,focus,background={},nil,{}
        log(if enabled then "on" else "off")
    end
    if saveIn>0 then
        saveIn-=dt
        if saveIn<=0 or not enabled then
            saveIn=0
            log("filter "..title().." saved="..tostring(vise.storage.set("animal_filter",filters[current])))
        end
    end
    if not enabled or not vise.native.available() then lastGameplay=-math.huge return end
    local okPause,paused=pcall(N,"MISC::_GET_PAUSE_STATE_FLAGS","->b")
    if okPause and paused then
        lastGameplay=-math.huge
        return
    end
    local now=vise.perf.now_ms()
    if now-lastGameplay>150 then scanIn=0 end
    lastGameplay=now
    keys(dt)
    elapsed+=dt
    local p=N("PLAYER::PLAYER_PED_ID","->h")
    if not valid(p) then tracked={} lockedHandle=nil points,focus,background={},nil,{} status="Waiting" return end
    px,py,pz=N("ENTITY::GET_ENTITY_COORDS","h,b->v3",p,true)
    local _,_,yaw=N("CAMERA::GET_GAMEPLAY_CAM_ROT","i32->v3",2)
    angle=yaw
    scanIn-=dt
    if scanIn>0 then selectContact() advance(dt) return end
    scanIn=0.2
    local result,dim=scan(p)
    background=dim or {}
    local old=focus
    points=result or {}
    selectContact()
    advance(dt)
    status=if result then (if filters[current]=="all" then "No contacts" else "No contacts (filtered)") else "Scan unavailable"
    if first or (focus and focus.rank>0 and (not old or old.id~=focus.id)) then
        log(string.format("%d contacts | %s | yaw %.2f",#points,if focus then focus.name.." "..math.floor(focus.d).." m" else status,angle))
        first=false
    end
end

local gray={0.76,0.79,0.78}
local green={0.57,1,0.52}
local amber={1,0.78,0.24}
local red={1,0.10,0.13}
local rare={1,0.41,0.16}
local pale={0.86,1,0.80}
local sin,cos=math.sin,math.cos
local rendered=false
local function hud()
    local w,h=ui.viewport_size()
    if w<100 or h<100 then return end
    local k=math.clamp(math.min(h/1080,w/1440),0.78,1.65)
    local cx,cy=math.floor(w*0.026+136*k),math.floor(h*0.093+151*k)
    local function rect(x,y,b,d,c,a,r)
        ui.draw_rect(cx+x*k,cy+y*k,b*k,d*k,c[1],c[2],c[3],a,(r or 0)*k)
    end
    local function disk(x,y,r,c,a) rect(x-r,y-r,2*r,2*r,c,a,r) end
    local function line(x,y,b,d,c,a,t)
        ui.draw_line(cx+x*k,cy+y*k,cx+b*k,cy+d*k,c[1],c[2],c[3],a,t*k)
    end
    local function label(x,y,s,c,right)
        local tw,th=ui.measure_text(s)
        ui.draw_text(math.floor(cx+x*k-(if right then tw else 0)),math.floor(cy+y*k-th/2),s,c[1],c[2],c[3],1)
    end
    local function question(x,y,c,dim)
        local tw,th=ui.measure_text("?")
        disk(x,y,math.max(5,th*0.49/k),{0.01,0.055,0.035},0.95)
        ui.draw_text(math.floor(cx+x*k-tw/2),math.floor(cy+y*k-th/2),"?",c[1],c[2],c[3],if dim then 0.65 else 1)
    end
    local function ring(r,count,fraction,c,opacity,width,offset)
        local delta=tau/count
        for i=0,count-1 do
            local a=i*delta+(offset or 0)
            local b=a+delta*fraction
            line(sin(a)*r,-cos(a)*r,sin(b)*r,-cos(b)*r,c,opacity,width)
        end
    end
    rect(-135,-151,270,321,{0.01,0.045,0.033},0.88,14)
    rect(-122,-138,3,11,green,1,1)
    label(-112,-133,"-  "..title().."  +",pale)
    if lockedHandle then
        label(122,-133,"LOCKED",amber,true)
    else
        label(122,-133,string.format("%02d   /   %d m",#points,RANGE),green,true)
    end
    disk(0,0,117,green,0.11)
    disk(0,0,114,green,0.68)
    disk(0,0,112,{0.015,0.105,0.058},1)
    for i=0,15 do
        local a=i*tau/16
        line(0,0,111*sin(a),-111*cos(a),green,if i%2==0 then 0.22 else 0.09,1)
    end
    ring(37,24,0.52,green,0.37,1)
    ring(74,48,0.53,green,0.42,1)
    for i=0,59 do
        local a=tau*i/60
        local r=if i%5==0 then 101 else 107
        line(r*sin(a),-r*cos(a),110*sin(a),-110*cos(a),green,if i%5==0 then 0.9 else 0.38,1.25)
    end
    for i=0,22 do
        local a=sweep-i*0.029
        line(0,0,110*sin(a),-110*cos(a),green,0.078*(1-i/23),3.7)
    end
    line(0,0,111*sin(sweep),-111*cos(sweep),green,0.75,1.3)
    line(-5,-118,0,-111,pale,1,2)
    line(0,-111,5,-118,pale,1,2)
    local co,si=cos(angle),sin(angle)
    -- Background dots never enter the sweep audio or target selection lists.
    for _,v in ipairs(background) do
        local dx,dy=v.x-px,v.y-py
        local x,y=(dx*co+dy*si)*110/RANGE,(dx*si-dy*co)*110/RANGE
        if v.dead then
            -- Keep the X clear of the player arrow at arm's length.
            local radius=math.sqrt(x*x+y*y)
            if radius<12 then
                if radius<0.001 then x,y=0,-12 else x,y=x*12/radius,y*12/radius end
            end
            local r=if v.small then 2.2 else 3.8
            local alpha=if v.small then 0.60 else 1
            local width=if v.small then 1.3 else 2
            line(x-r,y-r,x+r,y+r,gray,alpha,width)
            line(x-r,y+r,x+r,y-r,gray,alpha,width)
        elseif v.unknown then
            question(x,y,if v.danger then red else green,true)
        else
            disk(x,y,1.55,if v.danger then red else green,if v.danger then 0.85 else 0.56)
        end
    end
    local highlight=green
    for _,v in ipairs(points) do
        local dx,dy=v.x-px,v.y-py
        local x,y=(dx*co+dy*si)*110/RANGE,(dx*si-dy*co)*110/RANGE
        local c=if v.danger then red elseif v.rank>0 then rare elseif v==focus then amber else green
        local r=dotRadius(v,v==focus)
        local pulse=1-((sweep-math.atan2(x,-y))%tau)/tau
        disk(x,y,r*3.1,c,0.06+0.07*pulse)
        disk(x,y,r*1.8,c,0.22)
        if v.name=="Wildlife" then
            question(x,y,c,false)
        else
            disk(x,y,r,c,0.85+0.15*pulse)
            disk(x,y,1.4,pale,0.95)
        end
        if v==focus then
            highlight=c
            for j=0,3 do
                local a=j*math.pi/2
                line(x+8*cos(a)-2*sin(a),y+8*sin(a)+2*cos(a),x+8*cos(a)+2*sin(a),y+8*sin(a)-2*cos(a),c,0.95,1.5)
            end
        end
    end
    disk(0,0,6,{0,0.06,0.025},0.85)
    line(-4,3,0,-4,pale,1,2)
    line(0,-4,4,3,pale,1,2)
    line(-120,128,120,128,green,0.32,1)
    local text=if focus then focus.name else status
    local dist=if focus then string.format("%.1f m",focus.d) else "--"
    local maxw=224*k-ui.measure_text(dist)
    if ui.measure_text(text)>maxw then
        while #text>1 and ui.measure_text(text.."...")>maxw do text=text:sub(1,-2) end
        text=text.."..."
    end
    label(-120,148,text,highlight)
    label(120,148,dist,pale,true)
    if not rendered then rendered=true log("HUD ready "..w.."x"..h) end
end
local function fault(e)
    enabled=false
    log("disabled: "..tostring(e))
end
vise.on_tick(function(dt)
    local success,e=pcall(step,math.clamp(dt or 0.016,0,0.1))
    if not success then fault(e) end
end)
vise.ui.on_hud(function()
    if enabled and vise.perf.now_ms()-lastGameplay<=150 then
        local success,e=pcall(hud)
        if not success then fault(e) end
    end
end)
log("v1.0.11 | pause-aware | starts hidden | F8 | "..#filters.." filters | "..title())

