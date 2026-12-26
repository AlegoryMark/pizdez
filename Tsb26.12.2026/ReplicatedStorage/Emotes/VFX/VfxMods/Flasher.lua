-- ModuleScript: Flasher
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Flasher

-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    ["0"] = "rbxassetid://111651761319809",
    ["1"] = "rbxassetid://117411418894368",
    ["10"] = "rbxassetid://105986165436397",
    ["100"] = "rbxassetid://115440157818242",
    ["101"] = "rbxassetid://97562217180674",
    ["102"] = "rbxassetid://105464849099190",
    ["103"] = "rbxassetid://111920034317666",
    ["104"] = "rbxassetid://109586939739387",
    ["105"] = "rbxassetid://109378804466601",
    ["106"] = "rbxassetid://119040355840779",
    ["107"] = "rbxassetid://116812890435249",
    ["108"] = "rbxassetid://125357573587017",
    ["109"] = "rbxassetid://70626720867031",
    ["11"] = "rbxassetid://127201857514395",
    ["110"] = "rbxassetid://136231707252460",
    ["111"] = "rbxassetid://89043606126003",
    ["112"] = "rbxassetid://95863976617487",
    ["113"] = "rbxassetid://140324514893162",
    ["114"] = "rbxassetid://85216601367842",
    ["115"] = "rbxassetid://95479080476370",
    ["116"] = "rbxassetid://120258666105283",
    ["117"] = "rbxassetid://127956292994877",
    ["118"] = "rbxassetid://94824370860622",
    ["119"] = "rbxassetid://85880281873048",
    ["12"] = "rbxassetid://86884835756677",
    ["120"] = "rbxassetid://91442663763291",
    ["121"] = "rbxassetid://138779919458339",
    ["122"] = "rbxassetid://126162865101795",
    ["123"] = "rbxassetid://87967521822264",
    ["124"] = "rbxassetid://108312300612968",
    ["125"] = "rbxassetid://126453866623013",
    ["126"] = "rbxassetid://111306175797294",
    ["127"] = "rbxassetid://118901206832629",
    ["128"] = "rbxassetid://75841122639353",
    ["129"] = "rbxassetid://118480916766224",
    ["13"] = "rbxassetid://93930057929531",
    ["130"] = "rbxassetid://130439555992494",
    ["131"] = "rbxassetid://131466577021500",
    ["132"] = "rbxassetid://79743251637737",
    ["133"] = "rbxassetid://106307656388487",
    ["134"] = "rbxassetid://93788083493576",
    ["135"] = "rbxassetid://104251674819393",
    ["136"] = "rbxassetid://78604619214933",
    ["137"] = "rbxassetid://82141525071889",
    ["138"] = "rbxassetid://87348078496265",
    ["139"] = "rbxassetid://101459614439470",
    ["14"] = "rbxassetid://112293039327549",
    ["140"] = "rbxassetid://86649178520150",
    ["141"] = "rbxassetid://95041733044555",
    ["142"] = "rbxassetid://88160487332191",
    ["143"] = "rbxassetid://96593170057342",
    ["144"] = "rbxassetid://122744162885620",
    ["145"] = "rbxassetid://74082310442527",
    ["146"] = "rbxassetid://73781721278954",
    ["147"] = "rbxassetid://82756659768908",
    ["148"] = "rbxassetid://72150798822471",
    ["149"] = "rbxassetid://81459656830875",
    ["15"] = "rbxassetid://82806180294266",
    ["150"] = "rbxassetid://124148063492038",
    ["151"] = "rbxassetid://132180065797529",
    ["152"] = "rbxassetid://102046078190089",
    ["153"] = "rbxassetid://72693218431013",
    ["154"] = "rbxassetid://121533330592288",
    ["155"] = "rbxassetid://71693742734959",
    ["156"] = "rbxassetid://127157055019428",
    ["157"] = "rbxassetid://130642865826368",
    ["158"] = "rbxassetid://115841275579160",
    ["159"] = "rbxassetid://111574185858677",
    ["16"] = "rbxassetid://101045628924634",
    ["17"] = "rbxassetid://102314512774441",
    ["18"] = "rbxassetid://120482775886208",
    ["160"] = "rbxassetid://131332470836432",
    ["161"] = "rbxassetid://78748711180158",
    ["162"] = "rbxassetid://133211719427656",
    ["163"] = "rbxassetid://89892651104572",
    ["164"] = "rbxassetid://73465268254591",
    ["165"] = "rbxassetid://134125406413849",
    ["166"] = "rbxassetid://130428443529029",
    ["167"] = "rbxassetid://82720247882795",
    ["168"] = "rbxassetid://87840795725655",
    ["169"] = "rbxassetid://96668101726621",
    ["170"] = "rbxassetid://75932659884927",
    ["171"] = "rbxassetid://78632291246653",
    ["172"] = "rbxassetid://127917068859254",
    ["173"] = "rbxassetid://100713927500306",
    ["174"] = "rbxassetid://72257980717029",
    ["175"] = "rbxassetid://84444171894807",
    ["176"] = "rbxassetid://96635218567987",
    ["177"] = "rbxassetid://123434083021030",
    ["178"] = "rbxassetid://140399957402129",
    ["179"] = "rbxassetid://84181249296286",
    ["180"] = "rbxassetid://112782185427105",
    ["181"] = "rbxassetid://121307151398367",
    ["182"] = "rbxassetid://88591113747928",
    ["183"] = "rbxassetid://119616460691691",
    ["184"] = "rbxassetid://111549455978457",
    ["185"] = "rbxassetid://121499989965209",
    ["186"] = "rbxassetid://72064091204056",
    ["187"] = "rbxassetid://91021258549260",
    ["188"] = "rbxassetid://122853313103385",
    ["189"] = "rbxassetid://83342609662477",
    ["19"] = "rbxassetid://96000422323297",
    ["190"] = "rbxassetid://103326749504396",
    ["191"] = "rbxassetid://80958385547853",
    ["192"] = "rbxassetid://76579515827927",
    ["193"] = "rbxassetid://78331110886723",
    ["194"] = "rbxassetid://132734363617338",
    ["195"] = "rbxassetid://129191561481081",
    ["196"] = "rbxassetid://87663109746601",
    ["197"] = "rbxassetid://86479769760754",
    ["198"] = "rbxassetid://127739775214715",
    ["199"] = "rbxassetid://117591522481101",
    ["2"] = "rbxassetid://116691853157417",
    ["20"] = "rbxassetid://103553586324647",
    ["200"] = "rbxassetid://119021013365213",
    ["201"] = "rbxassetid://72876669662108",
    ["202"] = "rbxassetid://87228168906493",
    ["203"] = "rbxassetid://87023220355724",
    ["204"] = "rbxassetid://111092110311298",
    ["205"] = "rbxassetid://94048114848355",
    ["206"] = "rbxassetid://121797765493348",
    ["207"] = "rbxassetid://125100120794486",
    ["208"] = "rbxassetid://81361258101165",
    ["209"] = "rbxassetid://70374448534811",
    ["21"] = "rbxassetid://110080835500264",
    ["210"] = "rbxassetid://77698044249141",
    ["211"] = "rbxassetid://109316200198432",
    ["212"] = "rbxassetid://98813998726484",
    ["213"] = "rbxassetid://134233079915506",
    ["214"] = "rbxassetid://90608503434461",
    ["215"] = "rbxassetid://127397257527199",
    ["216"] = "rbxassetid://118602612783399",
    ["217"] = "rbxassetid://80182669524799",
    ["218"] = "rbxassetid://88158201167686",
    ["219"] = "rbxassetid://97765781187821",
    ["22"] = "rbxassetid://114420999143627",
    ["220"] = "rbxassetid://94319794770268",
    ["221"] = "rbxassetid://116851393411343",
    ["222"] = "rbxassetid://102951737565795",
    ["223"] = "rbxassetid://130023347629597",
    ["224"] = "rbxassetid://109479281837299",
    ["225"] = "rbxassetid://140296569987410",
    ["226"] = "rbxassetid://140705939559830",
    ["227"] = "rbxassetid://93858798350229",
    ["228"] = "rbxassetid://131506462024228",
    ["229"] = "rbxassetid://91342512062672",
    ["23"] = "rbxassetid://102184349104265",
    ["230"] = "rbxassetid://123867750558728",
    ["231"] = "rbxassetid://127325297419835",
    ["232"] = "rbxassetid://72923487186980",
    ["233"] = "rbxassetid://129347449423506",
    ["234"] = "rbxassetid://103547047054316",
    ["235"] = "rbxassetid://131892378598770",
    ["236"] = "rbxassetid://85899632255457",
    ["237"] = "rbxassetid://104423497525601",
    ["238"] = "rbxassetid://123710778172972",
    ["239"] = "rbxassetid://118604107344907",
    ["24"] = "rbxassetid://134530273985669",
    ["240"] = "rbxassetid://105497414466688",
    ["241"] = "rbxassetid://92877115880745",
    ["242"] = "rbxassetid://127561698233109",
    ["243"] = "rbxassetid://81885824131982",
    ["244"] = "rbxassetid://112578321223226",
    ["245"] = "rbxassetid://74976776010926",
    ["246"] = "rbxassetid://111111441861090",
    ["247"] = "rbxassetid://105628335889170",
    ["248"] = "rbxassetid://75239422293993",
    ["249"] = "rbxassetid://81696873711947",
    ["25"] = "rbxassetid://108454862990037",
    ["250"] = "rbxassetid://115885007072713",
    ["251"] = "rbxassetid://99066164832440",
    ["252"] = "rbxassetid://97356385951035",
    ["253"] = "rbxassetid://137020112050677",
    ["254"] = "rbxassetid://78253840804420",
    ["255"] = "rbxassetid://132745317291028",
    ["256"] = "rbxassetid://114226130495287",
    ["257"] = "rbxassetid://130205787532592",
    ["258"] = "rbxassetid://84093961755567",
    ["259"] = "rbxassetid://118491992345264",
    ["26"] = "rbxassetid://79149126789308",
    ["260"] = "rbxassetid://100196554564840",
    ["261"] = "rbxassetid://78059032283615",
    ["262"] = "rbxassetid://105517665172013",
    ["263"] = "rbxassetid://117022730528546",
    ["264"] = "rbxassetid://133131327514053",
    ["265"] = "rbxassetid://105039231999068",
    ["266"] = "rbxassetid://79244097368151",
    ["267"] = "rbxassetid://125188514544234",
    ["268"] = "rbxassetid://100904990592003",
    ["269"] = "rbxassetid://81483608795120",
    ["27"] = "rbxassetid://89019307041039",
    ["270"] = "rbxassetid://139909293299471",
    ["271"] = "rbxassetid://90076885142059",
    ["272"] = "rbxassetid://90942930821877",
    ["273"] = "rbxassetid://136306647994160",
    ["274"] = "rbxassetid://113788422352873",
    ["275"] = "rbxassetid://111231353303621",
    ["276"] = "rbxassetid://89780929995724",
    ["277"] = "rbxassetid://83348892753091",
    ["278"] = "rbxassetid://129864995637241",
    ["279"] = "rbxassetid://104306296555965",
    ["28"] = "rbxassetid://120494909913613",
    ["280"] = "rbxassetid://131819539283549",
    ["281"] = "rbxassetid://97647367343131",
    ["282"] = "rbxassetid://80933242276319",
    ["283"] = "rbxassetid://131260366472898",
    ["284"] = "rbxassetid://128639851832983",
    ["285"] = "rbxassetid://114181675112788",
    ["286"] = "rbxassetid://77413970702022",
    ["287"] = "rbxassetid://135002553186996",
    ["288"] = "rbxassetid://114060236152273",
    ["289"] = "rbxassetid://96069689316109",
    ["29"] = "rbxassetid://133953152053267",
    ["290"] = "rbxassetid://138513502027747",
    ["291"] = "rbxassetid://93332502401781",
    ["292"] = "rbxassetid://110612826082965",
    ["293"] = "rbxassetid://137790027188364",
    ["294"] = "rbxassetid://83505890075413",
    ["295"] = "rbxassetid://140363280696116",
    ["296"] = "rbxassetid://127100019330650",
    ["297"] = "rbxassetid://112719474557911",
    ["298"] = "rbxassetid://138120002142124",
    ["299"] = "rbxassetid://136355752604783",
    ["3"] = "rbxassetid://113168418255095",
    ["30"] = "rbxassetid://131518164186789",
    ["300"] = "rbxassetid://78707741463450",
    ["301"] = "rbxassetid://84996789403401",
    ["302"] = "rbxassetid://118065805737120",
    ["303"] = "rbxassetid://75373791195801",
    ["304"] = "rbxassetid://121777117748541",
    ["305"] = "rbxassetid://97373194756400",
    ["306"] = "rbxassetid://133986582187453",
    ["307"] = "rbxassetid://93942112395058",
    ["308"] = "rbxassetid://131403424476087",
    ["309"] = "rbxassetid://87536518769101",
    ["31"] = "rbxassetid://136643273379118",
    ["310"] = "rbxassetid://97000105588901",
    ["311"] = "rbxassetid://113918059180306",
    ["312"] = "rbxassetid://137912356390842",
    ["313"] = "rbxassetid://137343161515726",
    ["314"] = "rbxassetid://84905636277842",
    ["315"] = "rbxassetid://99219496705285",
    ["316"] = "rbxassetid://106320702794446",
    ["317"] = "rbxassetid://138231744229592",
    ["318"] = "rbxassetid://123010908699195",
    ["319"] = "rbxassetid://83894591422270",
    ["32"] = "rbxassetid://95732346347976",
    ["320"] = "rbxassetid://103743579984658",
    ["321"] = "rbxassetid://139173813636874",
    ["322"] = "rbxassetid://93525627994726",
    ["323"] = "rbxassetid://124548608943799",
    ["324"] = "rbxassetid://135146876787894",
    ["325"] = "rbxassetid://98107839808342",
    ["326"] = "rbxassetid://117685599853343",
    ["327"] = "rbxassetid://140504925961114",
    ["328"] = "rbxassetid://119949476616472",
    ["329"] = "rbxassetid://125704716023639",
    ["33"] = "rbxassetid://91474712984345",
    ["330"] = "rbxassetid://132506845772447",
    ["331"] = "rbxassetid://85767634905730",
    ["332"] = "rbxassetid://94723379760907",
    ["333"] = "rbxassetid://102451071189121",
    ["334"] = "rbxassetid://125594817142350",
    ["335"] = "rbxassetid://116933432878347",
    ["336"] = "rbxassetid://92304529255881",
    ["337"] = "rbxassetid://105412693684294",
    ["338"] = "rbxassetid://71829194421831",
    ["339"] = "rbxassetid://136627010872360",
    ["34"] = "rbxassetid://131167567808161",
    ["340"] = "rbxassetid://118043497637241",
    ["341"] = "rbxassetid://110576701199269",
    ["342"] = "rbxassetid://137685712660363",
    ["343"] = "rbxassetid://80870022874994",
    ["344"] = "rbxassetid://98084546235329",
    ["345"] = "rbxassetid://115912976809368",
    ["346"] = "rbxassetid://127828183823349",
    ["347"] = "rbxassetid://124396386292282",
    ["348"] = "rbxassetid://130743928378728",
    ["349"] = "rbxassetid://74273230526465",
    ["35"] = "rbxassetid://137846673640678",
    ["350"] = "rbxassetid://88313072850468",
    ["351"] = "rbxassetid://129050056416376",
    ["352"] = "rbxassetid://87149990187318",
    ["353"] = "rbxassetid://121375077380318",
    ["354"] = "rbxassetid://75045520790746",
    ["355"] = "rbxassetid://123673658228246",
    ["356"] = "rbxassetid://135962601726972",
    ["357"] = "rbxassetid://118327669696094",
    ["358"] = "rbxassetid://88355445758012",
    ["359"] = "rbxassetid://91679124745077",
    ["36"] = "rbxassetid://89184622705087",
    ["360"] = "rbxassetid://110836122093492",
    ["361"] = "rbxassetid://116699406859064",
    ["362"] = "rbxassetid://111343817554684",
    ["363"] = "rbxassetid://98014708844402",
    ["364"] = "rbxassetid://113543809363984",
    ["365"] = "rbxassetid://125757858151079",
    ["366"] = "rbxassetid://82129260942941",
    ["367"] = "rbxassetid://94359162941365",
    ["368"] = "rbxassetid://116643703276576",
    ["369"] = "rbxassetid://101158776989944",
    ["37"] = "rbxassetid://93008620150175",
    ["370"] = "rbxassetid://78200831178348",
    ["371"] = "rbxassetid://123729554842952",
    ["372"] = "rbxassetid://121637422339632",
    ["373"] = "rbxassetid://101150409394210",
    ["374"] = "rbxassetid://84275745015623",
    ["375"] = "rbxassetid://77100512310162",
    ["376"] = "rbxassetid://135032787205325",
    ["377"] = "rbxassetid://77643172306000",
    ["378"] = "rbxassetid://84594792366998",
    ["379"] = "rbxassetid://111147576295648",
    ["38"] = "rbxassetid://97582994796761",
    ["380"] = "rbxassetid://132425552391764",
    ["381"] = "rbxassetid://123020368731281",
    ["382"] = "rbxassetid://106950021555845",
    ["383"] = "rbxassetid://128054580200205",
    ["384"] = "rbxassetid://117393917349068",
    ["385"] = "rbxassetid://90595988965530",
    ["386"] = "rbxassetid://101646444215764",
    ["387"] = "rbxassetid://135117852889203",
    ["388"] = "rbxassetid://93573948782314",
    ["389"] = "rbxassetid://91603985056687",
    ["39"] = "rbxassetid://119488198135430",
    ["390"] = "rbxassetid://124277597609830",
    ["391"] = "rbxassetid://112422223082265",
    ["392"] = "rbxassetid://107175848044294",
    ["393"] = "rbxassetid://70548545047908",
    ["394"] = "rbxassetid://107466241921902",
    ["395"] = "rbxassetid://127509257981022",
    ["396"] = "rbxassetid://135556815663386",
    ["397"] = "rbxassetid://84889046058294",
    ["398"] = "rbxassetid://126437283506921",
    ["399"] = "rbxassetid://131143809449190",
    ["4"] = "rbxassetid://137605060950859",
    ["40"] = "rbxassetid://86093542710023",
    ["400"] = "rbxassetid://108770793498809",
    ["401"] = "rbxassetid://73848892021790",
    ["402"] = "rbxassetid://100171648899562",
    ["403"] = "rbxassetid://82311633028004",
    ["404"] = "rbxassetid://86095709846545",
    ["405"] = "rbxassetid://126914561874242",
    ["406"] = "rbxassetid://129771337810951",
    ["407"] = "rbxassetid://117909956231200",
    ["408"] = "rbxassetid://72641391738931",
    ["409"] = "rbxassetid://109207604580762",
    ["41"] = "rbxassetid://102803692186317",
    ["410"] = "rbxassetid://104688486204268",
    ["411"] = "rbxassetid://127953143171290",
    ["412"] = "rbxassetid://80248976813150",
    ["413"] = "rbxassetid://133368378986834",
    ["414"] = "rbxassetid://103973319605653",
    ["415"] = "rbxassetid://75228526848082",
    ["416"] = "rbxassetid://111773919689833",
    ["417"] = "rbxassetid://121330938140387",
    ["418"] = "rbxassetid://74336030054939",
    ["419"] = "rbxassetid://129123740747090",
    ["42"] = "rbxassetid://79580758313479",
    ["420"] = "rbxassetid://138353252392570",
    ["421"] = "rbxassetid://120832202508133",
    ["422"] = "rbxassetid://75778425845851",
    ["423"] = "rbxassetid://115654527150587",
    ["424"] = "rbxassetid://79025650818038",
    ["425"] = "rbxassetid://70650689209214",
    ["426"] = "rbxassetid://131226653279043",
    ["427"] = "rbxassetid://92299844148255",
    ["428"] = "rbxassetid://131174728547922",
    ["429"] = "rbxassetid://74871317717527",
    ["43"] = "rbxassetid://100923405351384",
    ["430"] = "rbxassetid://136498445298266",
    ["431"] = "rbxassetid://74930923113453",
    ["432"] = "rbxassetid://106207314069183",
    ["433"] = "rbxassetid://75665691444834",
    ["434"] = "rbxassetid://114588383069704",
    ["435"] = "rbxassetid://131203524622980",
    ["436"] = "rbxassetid://132922949752389",
    ["437"] = "rbxassetid://87500619580277",
    ["438"] = "rbxassetid://80341522788433",
    ["439"] = "rbxassetid://82437377393094",
    ["44"] = "rbxassetid://114272358037925",
    ["440"] = "rbxassetid://103318621071813",
    ["441"] = "rbxassetid://109039237151291",
    ["442"] = "rbxassetid://135333374159809",
    ["443"] = "rbxassetid://135931675172160",
    ["444"] = "rbxassetid://127590851944988",
    ["445"] = "rbxassetid://84991527090859",
    ["446"] = "rbxassetid://93122972192698",
    ["447"] = "rbxassetid://84124517879214",
    ["448"] = "rbxassetid://114935771502954",
    ["449"] = "rbxassetid://126870552512740",
    ["45"] = "rbxassetid://103065655738532",
    ["450"] = "rbxassetid://81270365635133",
    ["451"] = "rbxassetid://124823265997117",
    ["452"] = "rbxassetid://119274811584886",
    ["453"] = "rbxassetid://125914921692283",
    ["454"] = "rbxassetid://117018253558475",
    ["455"] = "rbxassetid://88340857661797",
    ["456"] = "rbxassetid://134992833045063",
    ["457"] = "rbxassetid://91321748422192",
    ["458"] = "rbxassetid://138691336459989",
    ["459"] = "rbxassetid://112750565059852",
    ["46"] = "rbxassetid://127767326241313",
    ["460"] = "rbxassetid://104428895510739",
    ["461"] = "rbxassetid://126511189709064",
    ["462"] = "rbxassetid://107167179996314",
    ["463"] = "rbxassetid://83188911572058",
    ["464"] = "rbxassetid://99312505452032",
    ["465"] = "rbxassetid://117741293438305",
    ["466"] = "rbxassetid://94544672686745",
    ["467"] = "rbxassetid://94990118968089",
    ["468"] = "rbxassetid://103719667661807",
    ["469"] = "rbxassetid://71457309117801",
    ["47"] = "rbxassetid://121940266773778",
    ["470"] = "rbxassetid://113612491654651",
    ["471"] = "rbxassetid://102621438137363",
    ["472"] = "rbxassetid://79933808846838",
    ["473"] = "rbxassetid://115771652130479",
    ["474"] = "rbxassetid://105841236643282",
    ["475"] = "rbxassetid://90927680550580",
    ["476"] = "rbxassetid://114344681909087",
    ["477"] = "rbxassetid://123468906818921",
    ["478"] = "rbxassetid://110917013571675",
    ["479"] = "rbxassetid://126528781191041",
    ["48"] = "rbxassetid://90591011040097",
    ["480"] = "rbxassetid://84380574998637",
    ["481"] = "rbxassetid://106418373243873",
    ["482"] = "rbxassetid://87309883631638",
    ["483"] = "rbxassetid://93990419342007",
    ["484"] = "rbxassetid://139351335228972",
    ["485"] = "rbxassetid://112897898402938",
    ["486"] = "rbxassetid://86298471443356",
    ["487"] = "rbxassetid://115337156425350",
    ["488"] = "rbxassetid://75515702916344",
    ["489"] = "rbxassetid://93587963841435",
    ["49"] = "rbxassetid://107083518643587",
    ["490"] = "rbxassetid://78795087073473",
    ["491"] = "rbxassetid://91344460371654",
    ["492"] = "rbxassetid://122611162806504",
    ["493"] = "rbxassetid://136022578759445",
    ["494"] = "rbxassetid://122005402852230",
    ["495"] = "rbxassetid://104080342833018",
    ["496"] = "rbxassetid://128874105128742",
    ["497"] = "rbxassetid://132395893456909",
    ["498"] = "rbxassetid://115137961626445",
    ["499"] = "rbxassetid://136259178657455",
    ["5"] = "rbxassetid://138664681577064",
    ["50"] = "rbxassetid://136312390664517",
    ["500"] = "rbxassetid://103428545780239",
    ["501"] = "rbxassetid://87806050818407",
    ["502"] = "rbxassetid://92613267825346",
    ["503"] = "rbxassetid://74743040473711",
    ["504"] = "rbxassetid://93954675532497",
    ["505"] = "rbxassetid://129923392010728",
    ["506"] = "rbxassetid://135182245983782",
    ["507"] = "rbxassetid://116053252427402",
    ["508"] = "rbxassetid://99757432616346",
    ["509"] = "rbxassetid://78412934104426",
    ["51"] = "rbxassetid://91145869965881",
    ["510"] = "rbxassetid://125171661536695",
    ["511"] = "rbxassetid://110902313888528",
    ["512"] = "rbxassetid://71932519535597",
    ["513"] = "rbxassetid://136186248922654",
    ["514"] = "rbxassetid://111260495824599",
    ["515"] = "rbxassetid://116752751023568",
    ["516"] = "rbxassetid://99102673162216",
    ["517"] = "rbxassetid://130193832858012",
    ["518"] = "rbxassetid://132064123989730",
    ["519"] = "rbxassetid://97986673059486",
    ["52"] = "rbxassetid://122163116232202",
    ["520"] = "rbxassetid://70639606744396",
    ["521"] = "rbxassetid://84706801733668",
    ["522"] = "rbxassetid://133926289239573",
    ["523"] = "rbxassetid://133926289239573",
    ["524"] = "rbxassetid://73873494038879",
    ["525"] = "rbxassetid://85308770300958",
    ["526"] = "rbxassetid://99383097529105",
    ["527"] = "rbxassetid://106875548753854",
    ["528"] = "rbxassetid://80957009338852",
    ["529"] = "rbxassetid://136782268430386",
    ["53"] = "rbxassetid://124080211613493",
    ["530"] = "rbxassetid://124427886889350",
    ["531"] = "rbxassetid://83408141539118",
    ["532"] = "rbxassetid://77364496045648",
    ["533"] = "rbxassetid://89411989536630",
    ["534"] = "rbxassetid://79591421573303",
    ["535"] = "rbxassetid://93885694688610",
    ["536"] = "rbxassetid://93396823531225",
    ["537"] = "rbxassetid://81331273221985",
    ["538"] = "rbxassetid://74973313669241",
    ["539"] = "rbxassetid://108746659285856",
    ["54"] = "rbxassetid://113630113728425",
    ["540"] = "rbxassetid://73886911849636",
    ["541"] = "rbxassetid://135397581186663",
    ["542"] = "rbxassetid://97985768740150",
    ["543"] = "rbxassetid://77804302693070",
    ["544"] = "rbxassetid://123187759369332",
    ["545"] = "rbxassetid://100437932639501",
    ["546"] = "rbxassetid://80368608814214",
    ["547"] = "rbxassetid://96768929259669",
    ["548"] = "rbxassetid://98944675761984",
    ["549"] = "rbxassetid://115572175084177",
    ["55"] = "rbxassetid://82853983707753",
    ["550"] = "rbxassetid://96384366172304",
    ["551"] = "rbxassetid://121501054685604",
    ["552"] = "rbxassetid://107753522325277",
    ["553"] = "rbxassetid://74053242031883",
    ["554"] = "rbxassetid://115352195311345",
    ["555"] = "rbxassetid://104841884578126",
    ["556"] = "rbxassetid://88056071960622",
    ["557"] = "rbxassetid://125886646369127",
    ["558"] = "rbxassetid://124985923974999",
    ["559"] = "rbxassetid://96711644109300",
    ["56"] = "rbxassetid://119621724099057",
    ["560"] = "rbxassetid://131894629604895",
    ["561"] = "rbxassetid://87171887806905",
    ["562"] = "rbxassetid://118746666361968",
    ["563"] = "rbxassetid://115945553401516",
    ["564"] = "rbxassetid://133603939436281",
    ["565"] = "rbxassetid://73523018981676",
    ["566"] = "rbxassetid://92085572433949",
    ["567"] = "rbxassetid://123068724075780",
    ["568"] = "rbxassetid://128760092863385",
    ["569"] = "rbxassetid://112017324322839",
    ["57"] = "rbxassetid://126656756192214",
    ["570"] = "rbxassetid://112017324322839",
    ["571"] = "rbxassetid://113072030232267",
    ["572"] = "rbxassetid://103636446520558",
    ["573"] = "rbxassetid://120658885583451",
    ["574"] = "rbxassetid://111333538400618",
    ["575"] = "rbxassetid://74494945093565",
    ["576"] = "rbxassetid://108205245530868",
    ["577"] = "rbxassetid://128750193188382",
    ["578"] = "rbxassetid://106255177037825",
    ["579"] = "rbxassetid://132425914213136",
    ["58"] = "rbxassetid://77397652123592",
    ["580"] = "rbxassetid://116769160074149",
    ["581"] = "rbxassetid://70890731116108",
    ["582"] = "rbxassetid://111811589760265",
    ["583"] = "rbxassetid://139358238670186",
    ["584"] = "rbxassetid://101900928292159",
    ["585"] = "rbxassetid://99222417623325",
    ["586"] = "rbxassetid://83527435957094",
    ["587"] = "rbxassetid://92706969690001",
    ["588"] = "rbxassetid://71171820716004",
    ["589"] = "rbxassetid://135513554026755",
    ["59"] = "rbxassetid://100765251661329",
    ["590"] = "rbxassetid://99108406502726",
    ["591"] = "rbxassetid://93230434796535",
    ["592"] = "rbxassetid://122979450333480",
    ["593"] = "rbxassetid://133791069496948",
    ["594"] = "rbxassetid://103161604694916",
    ["595"] = "rbxassetid://82273808208031",
    ["596"] = "rbxassetid://130710872574808",
    ["597"] = "rbxassetid://110575556954896",
    ["598"] = "rbxassetid://74501332681328",
    ["599"] = "rbxassetid://126723529498962",
    ["6"] = "rbxassetid://103680640406719",
    ["60"] = "rbxassetid://133917486348351",
    ["600"] = "rbxassetid://135200399005108",
    ["601"] = "rbxassetid://96876080864811",
    ["602"] = "rbxassetid://130617774649562",
    ["603"] = "rbxassetid://83717231334647",
    ["604"] = "rbxassetid://121918475972738",
    ["605"] = "rbxassetid://86981199521004",
    ["606"] = "rbxassetid://101192178317893",
    ["61"] = "rbxassetid://107511461168504",
    ["62"] = "rbxassetid://101750865158357",
    ["63"] = "rbxassetid://81531580830385",
    ["64"] = "rbxassetid://79391699185324",
    ["65"] = "rbxassetid://77231284257719",
    ["66"] = "rbxassetid://83567165737208",
    ["67"] = "rbxassetid://90060038783630",
    ["68"] = "rbxassetid://117808833121788",
    ["69"] = "rbxassetid://74280705891602",
    ["7"] = "rbxassetid://70853770956007",
    ["70"] = "rbxassetid://95774488169464",
    ["71"] = "rbxassetid://88072094434938",
    ["72"] = "rbxassetid://81702014412560",
    ["73"] = "rbxassetid://91450086167931",
    ["74"] = "rbxassetid://80695491663461",
    ["75"] = "rbxassetid://137485489194658",
    ["76"] = "rbxassetid://110035431364266",
    ["77"] = "rbxassetid://109843578844451",
    ["78"] = "rbxassetid://72607774774233",
    ["79"] = "rbxassetid://101657043303456",
    ["8"] = "rbxassetid://102544579592353",
    ["80"] = "rbxassetid://103851286926860",
    ["81"] = "rbxassetid://94536040006533",
    ["82"] = "rbxassetid://85733840013335",
    ["83"] = "rbxassetid://109876452411729",
    ["84"] = "rbxassetid://133921267532866",
    ["85"] = "rbxassetid://90820754303404",
    ["86"] = "rbxassetid://124525681541083",
    ["87"] = "rbxassetid://85223773864901",
    ["88"] = "rbxassetid://112070328450062",
    ["89"] = "rbxassetid://137668986449569",
    ["9"] = "rbxassetid://105207956733451",
    ["90"] = "rbxassetid://121716496640328",
    ["91"] = "rbxassetid://101628380336798",
    ["92"] = "rbxassetid://122010906960127",
    ["93"] = "rbxassetid://107540744923468",
    ["94"] = "rbxassetid://101037745598166",
    ["95"] = "rbxassetid://78581206348195",
    ["96"] = "rbxassetid://80450330026507",
    ["97"] = "rbxassetid://94999828959443",
    ["98"] = "rbxassetid://117412777220171",
    ["99"] = "rbxassetid://139319177906422"
};
local library = require(game.ReplicatedStorage.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local dtwait = library.dtwait;
local _ = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local Able = library.Able;
local _ = library.LifeScale;
local _ = library.QuickFX;
local QuickWeld = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local script_vfx = script.vfx;
local u3 = {};
u3.__index = u3;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local Camera = game.Workspace.Camera;
local workspace_Thrown = workspace.Thrown;

function v1.FirstEvent(u4) -- Line: 648
    -- upvalues: u3 (copy), Maid (copy), QuickWeld (copy), script_vfx (copy), PlayAttachment (copy), TweenService (copy), workspace_Thrown (copy), u2 (copy), dtwait (copy), Able (copy), Camera (copy)
    local Char = u4.Char;
    local _ = Char == game.Players.LocalPlayer.Character;
    shared.NerfVfx({
        Script = script,
        Char = Char
    });
    local CleanupTable = u4.CleanupTable;
    local RealAnim = u4.RealAnim;
    local Bind = u4.Bind;
    local u5 = nil;
    tick();
    local _ = Char.Humanoid;
    local _ = Char.HumanoidRootPart;
    local _ = Char == game.Players.LocalPlayer.Character or game.Players.LocalPlayer.Character == u4.CutsceneBind;

    local function GetTorsoCF() -- Line: 679
        -- upvalues: Char (copy)
        local _, v6, _ = Char.HumanoidRootPart.CFrame:ToOrientation();

        return CFrame.new(Char.Torso.Position) * CFrame.Angles(0, v6, 0);
    end;

    local u7 = false;

    local function _() -- Line: 685
        -- upvalues: u7 (ref), RealAnim (copy), Bind (copy)
        if not u7 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u7 = true;

        return false;
    end;

    local u8 = setmetatable({}, u3);
    u8._maid = Maid.new();
    local u9 = nil;
    local u10 = false;

    local function Clean() -- Line: 699
        -- upvalues: u10 (ref), u9 (ref), u8 (copy)
        if not u10 then
            u10 = true;

            if u9 then
                u9:Disconnect();
            end;

            u8._maid:doCleaning();
        end;
    end;

    local u11 = nil;
    local u12 = nil;

    local function u13() -- Line: 715
        -- upvalues: u10 (ref), u9 (ref), u8 (copy), u5 (ref), u11 (ref), u12 (ref)
        if not u10 then
            u10 = true;

            if u9 then
                u9:Disconnect();
            end;

            u8._maid:doCleaning();
        end;

        if u5 then
            game.Debris:AddItem(u5, 0.5);
            game:GetService("TweenService"):Create(u5, TweenInfo.new(0.5), {
                Contrast = 0,
                Saturation = 0,
                Brightness = 0,
                TintColor = Color3.fromRGB(255, 255, 255)
            }):Play();
        end;

        if u11 then
            u11(0);
        end;

        if u12 then
            u12:Disconnect();
        end;

        if u9 then
            u9:Disconnect();
        end;
    end;

    if u4.CutsceneBind == game.Players.LocalPlayer.Character then
        u12 = u4.CutsceneBind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 743
            -- upvalues: u7 (ref), u13 (copy)
            u7 = true;
            u13();
        end);
        table.insert(CleanupTable, u12);
    end;

    local task_delay_ret = task.delay(15.93, function() -- Line: 751
        -- upvalues: u7 (ref), RealAnim (copy), Bind (copy), QuickWeld (ref), script_vfx (ref), u8 (copy), Char (copy), PlayAttachment (ref)
        local v14;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v14 = false;
        else
            v14 = true;
        end;

        if not v14 then
            return;
        end;

        PlayAttachment((QuickWeld({
            FX = script_vfx.LastImpactFx,
            Maid = u8._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0.572, 0, 15.136) * CFrame.Angles(-0.5664117021497198, 0, 0)
        })));
    end);
    u9 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 759
        -- upvalues: Bind (copy), u7 (ref), task_delay_ret (ref), u13 (copy), u9 (ref)
        if not (Bind and Bind.Parent) then
            u7 = true;

            if task_delay_ret then
                task.cancel(task_delay_ret);
            end;

            u13();

            return u9:Disconnect();
        end;
    end);
    task.delay(20, function() -- Line: 771
        -- upvalues: u12 (ref), u9 (ref)
        if u12 then
            u12:Disconnect();
        end;

        if u9 then
            return u9:Disconnect();
        end;
    end);
    table.insert(CleanupTable, u9);
    task.delay(20, function() -- Line: 784
        -- upvalues: u10 (ref), u9 (ref), u8 (copy)
        if not u10 then
            u10 = true;

            if u9 then
                u9:Disconnect();
            end;

            u8._maid:doCleaning();
        end;
    end);
    local v15;

    if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u7 = true;
        v15 = false;
    else
        v15 = true;
    end;

    if not v15 then
        return;
    end;

    local function _(p16) -- Line: 792
        -- upvalues: CleanupTable (copy)
        game.Debris:AddItem(p16, 23);
        table.insert(CleanupTable, p16);
    end;

    local function tween(u17, u18, u19) -- Line: 797
        -- upvalues: TweenService (ref), u7 (ref), RealAnim (copy), Bind (copy)
        task.spawn(function() -- Line: 798
            -- upvalues: u17 (copy), TweenService (ref), u18 (copy), u19 (copy), u7 (ref), RealAnim (ref), Bind (ref)
            if u17:FindFirstChildWhichIsA("SpecialMesh") then
                TweenService:Create(u17, u18, {
                    CFrame = u19.cframe
                }):Play();
                TweenService:Create(u17:FindFirstChildWhichIsA("SpecialMesh"), u18, {
                    Scale = u19.scale
                }):Play();
            else
                TweenService:Create(u17, u18, {
                    CFrame = u19.cframe,
                    Size = u19.size,
                    Transparency = u19.transparency1
                }):Play();
            end;

            for _, child in pairs(u17:GetChildren()) do
                if child:IsA("Decal") then
                    local v20;

                    if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u7 = true;
                        v20 = false;
                    else
                        v20 = true;
                    end;

                    if not v20 then
                        return;
                    end;

                    TweenService:Create(child, u18, {
                        Transparency = u19.transparency2
                    }):Play();
                end;
            end;
        end);
    end;

    local function tweensequence(p21) -- Line: 818
        -- upvalues: u7 (ref), RealAnim (copy), Bind (copy)
        local twtype = p21.twtype;
        local childtype = p21.childtype;
        local newvalues = p21.newvalues;
        local amount = p21.amount;
        local particle = p21.particle;
        local name = p21.name;
        task.spawn(function() -- Line: 829
            -- upvalues: particle (copy), u7 (ref), RealAnim (ref), Bind (ref), name (copy), childtype (copy), amount (copy), twtype (copy), newvalues (copy)
            for _, child in pairs(particle:GetChildren()) do
                local v22;

                if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u7 = true;
                    v22 = false;
                else
                    v22 = true;
                end;

                if not v22 then
                    return;
                end;

                if name then
                    if child:IsA(childtype) and child.name == name then
                        local u23 = {};
                        local u24 = {};
                        task.spawn(function() -- Line: 839
                            -- upvalues: amount (ref), child (copy), twtype (ref), u23 (copy), newvalues (ref), u24 (copy)
                            for i = 1, amount do
                                local _ = i;

                                for _, v in pairs(child[twtype].Keypoints) do
                                    table.insert(u23, v);
                                end;

                                for _, v in pairs(u23) do
                                    local NumberSequenceKeypoint_new_ret = NumberSequenceKeypoint.new(v.Time + newvalues[1], v.Value + newvalues[2], v.Envelope + newvalues[3]);
                                    table.insert(u24, NumberSequenceKeypoint_new_ret);
                                end;

                                child[twtype] = NumberSequence.new(u24);
                                table.clear(u24);
                                table.clear(u23);
                                task.wait();
                            end;
                        end);
                    end;
                elseif child:IsA(childtype) then
                    local u25 = {};
                    local u26 = {};
                    task.spawn(function() -- Line: 863
                        -- upvalues: amount (ref), u7 (ref), RealAnim (ref), Bind (ref), child (copy), twtype (ref), u25 (copy), newvalues (ref), u26 (copy)
                        for i = 1, amount do
                            local v27;

                            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                                u7 = true;
                                v27 = false;
                            else
                                v27 = true;
                            end;

                            if not v27 then
                                return;
                            end;

                            local _ = i;

                            for _, v in pairs(child[twtype].Keypoints) do
                                table.insert(u25, v);
                            end;

                            for _, v in pairs(u25) do
                                local NumberSequenceKeypoint_new_ret = NumberSequenceKeypoint.new(v.Time + newvalues[1], v.Value + newvalues[2], v.Envelope + newvalues[3]);
                                table.insert(u26, NumberSequenceKeypoint_new_ret);
                            end;

                            child[twtype] = NumberSequence.new(u26);
                            table.clear(u26);
                            table.clear(u25);
                            task.wait();
                        end;
                    end);
                end;
            end;
        end);
    end;

    local function makemesh(p28) -- Line: 893
        -- upvalues: u7 (ref), RealAnim (copy), Bind (copy), CleanupTable (copy), workspace_Thrown (ref), u8 (copy)
        local v29;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v29 = false;
        else
            v29 = true;
        end;

        if not v29 then
            return;
        end;

        local v30 = p28.mesh:Clone();
        game.Debris:AddItem(v30, 23);
        table.insert(CleanupTable, v30);
        v30.Parent = workspace_Thrown;
        u8._maid:give(v30);
        v30.CFrame = p28.cframe;

        if v30:FindFirstChildWhichIsA("SpecialMesh") and p28.scale then
            v30:FindFirstChildWhichIsA("SpecialMesh").Scale = p28.scale;
        elseif p28.size then
            v30.Size = p28.size;
        end;

        local v31 = nil;

        for _, child in pairs(v30:GetChildren()) do
            if child:IsA("Decal") then
                local v32;

                if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u7 = true;
                    v32 = false;
                else
                    v32 = true;
                end;

                if not v32 then
                    break;
                end;

                child.Transparency = p28.transparency;
                v31 = true;
            end;
        end;

        if not v31 then
            v30.Transparency = p28.transparency;
        end;

        return v30;
    end;

    local u33 = Char == game.Players.LocalPlayer.Character and true or u4.CutsceneBind == game.Players.LocalPlayer.Character;
    task.spawn(function() -- Line: 932, Name: FirstEvent
        -- upvalues: u33 (copy), CleanupTable (copy), Char (copy), u11 (ref), u7 (ref), RealAnim (copy), Bind (copy), u2 (ref), u4 (copy), dtwait (ref), u8 (copy), TweenService (ref), PlayAttachment (ref), QuickWeld (ref), script_vfx (ref), u5 (ref), workspace_Thrown (ref), Able (ref), Camera (ref)
        local u34 = {};
        local l_script = script;

        if u33 then
            local Part = Instance.new("Part");
            table.insert(CleanupTable, Part);
            Part.Size = Vector3.new(100, 100, 100);
            Part.Anchored = true;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CanCollide = false;
            Part.CFrame = Char.PrimaryPart.CFrame;
            Part.Parent = workspace.Thrown;
            Part.Transparency = 1;
            Part.CastShadow = false;
            game.Debris:AddItem(Part, 5);
            local OverlapParams_new_ret = OverlapParams.new();
            OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Live };
            local PartsInPart = workspace:GetPartsInPart(Part, OverlapParams_new_ret);

            u11 = function(p35) -- Line: 959
                -- upvalues: u33 (ref), PartsInPart (copy)
                if not u33 then
                    return;
                end;

                if p35 == 0 then
                    for _, v in pairs(PartsInPart) do
                        if v:IsA("BasePart") then
                            v.LocalTransparencyModifier = 0;
                        end;
                    end;

                    return;
                end;

                for _, v in pairs(PartsInPart) do
                    if v:IsA("BasePart") then
                        v.LocalTransparencyModifier = p35;
                    end;
                end;
            end;
        end;

        local function v41(p36) -- Line: 982
            -- upvalues: u7 (ref), RealAnim (ref), Bind (ref), l_script (copy), u34 (copy), CleanupTable (ref)
            local v37;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v37 = false;
            else
                v37 = true;
            end;

            if not v37 then
                return;
            end;

            local v38 = l_script:FindFirstChild(p36);
            u34[p36] = {};

            for _, child in pairs(v38:GetChildren()) do
                local v39;

                if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u7 = true;
                    v39 = false;
                else
                    v39 = true;
                end;

                if not v39 then
                    break;
                end;

                local v40 = child:Clone();
                game.Debris:AddItem(v40, 23);
                table.insert(CleanupTable, v40);
                v40.Size = UDim2.new(0, 1, 0, 1);
                v40.Visible = true;
                v40.Parent = game.Players.LocalPlayer.PlayerGui.MobileJunk;
                u34[p36][tonumber(child.Name)] = v40;
            end;
        end;

        if u33 then
            for _, v in pairs({
                script["1"],
                script["1after"],
                script["2"],
                script["3"],
                script.white
            }) do
                local v42;

                if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u7 = true;
                    v42 = false;
                else
                    v42 = true;
                end;

                if not v42 then
                    return;
                end;

                v41((tostring(v)));
            end;

            spawn(function() -- Line: 1014
                -- upvalues: CleanupTable (ref), u7 (ref), RealAnim (ref), Bind (ref), u2 (ref)
                local Folder = Instance.new("Folder");
                game.Debris:AddItem(Folder, 23);
                table.insert(CleanupTable, Folder);
                Folder.Name = "HolderImpact";
                Folder.Parent = game.Players.LocalPlayer.PlayerGui.MobileJunk;

                for i = 1, 606 do
                    local v43;

                    if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u7 = true;
                        v43 = false;
                    else
                        v43 = true;
                    end;

                    if not v43 then
                        break;
                    end;

                    local v44 = script["1"]["2"]:Clone();
                    v44.Image = u2[tostring(i)];
                    v44.Name = tostring(i);
                    v44.Size = UDim2.new(0, 1, 0, 1);
                    v44.Visible = true;
                    v44.Parent = Folder;
                    local v45;

                    if i % 2 == 0 then
                        task.wait();
                        v45 = i;
                    else
                        v45 = i;
                    end;
                end;
            end);
        end;

        local u46 = 0;
        local u47 = Char;
        local targChar = u4.targChar;
        local v48 = nil;

        if u33 then
            for _, child in pairs(u47:GetChildren()) do
                if tostring(child) == "CamEntire" and (child:IsA("Model") and child:FindFirstChild("CamPart")) then
                    v48 = child.CamPart;
                    break;
                end;
            end;
        end;

        local v49;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v49 = false;
        else
            v49 = true;
        end;

        if not v49 then
            return;
        end;

        local u50;

        if u33 then
            local v51 = script.Impact:Clone();
            local v52 = v51;
            game.Debris:AddItem(v52, 23);
            table.insert(CleanupTable, v52);
            v51.Parent = game.Players.LocalPlayer.PlayerGui.MobileJunk;
            local v53 = script.white:Clone();
            game.Debris:AddItem(v53, 23);
            table.insert(CleanupTable, v53);
            v53.Parent = v51;
            u50 = v53;
            u50.Size = UDim2.new(0, 0.001, 0, 0.001);
        else
            u50 = nil;
        end;

        local u54 = {};
        local u55 = nil;
        local Color3_fromRGB = Color3.fromRGB;

        local function u72(p56, p57, p58) -- Line: 1079
            -- upvalues: u33 (ref), u34 (copy), u46 (ref), u7 (ref), RealAnim (ref), Bind (ref), u50 (ref), u11 (ref), dtwait (ref), u72 (ref), u55 (ref), Color3_fromRGB (copy)
            if not u33 then
                return;
            end;

            local u59 = u34[p56];
            local u60 = p56 == "yer";

            if p56 ~= "yer" and not u59 then
                warn("Impact function failed: No elements in imps[\'" .. tostring(p56) .. "\']");

                return;
            end;

            u46 = u46 + 1;
            local u61 = nil;
            local u62 = 1;
            local u63 = nil;
            tick();
            u63 = shared.loop(function() -- Line: 1104
                -- upvalues: u60 (copy), u62 (ref), u59 (copy), u7 (ref), RealAnim (ref), Bind (ref), u63 (ref), u46 (ref), u50 (ref), u11 (ref), dtwait (ref), u72 (ref), u55 (ref), Color3_fromRGB (ref), u61 (ref)
                local v64 = nil;

                if u60 then
                    local HolderImpact = game.Players.LocalPlayer.PlayerGui.MobileJunk:FindFirstChild("HolderImpact");

                    if HolderImpact then
                        v64 = HolderImpact:FindFirstChild(u62);
                    end;
                else
                    v64 = u59[u62];
                end;

                if v64 then
                    local v65;

                    if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u7 = true;
                        v65 = false;
                    else
                        v65 = true;
                    end;

                    if v65 then
                        u62 = u62 + 1;
                        v64.Visible = true;
                        v64.Size = UDim2.new(1, 0, 1, 0);

                        if u61 then
                            u61:Destroy();
                        end;

                        u61 = v64;

                        return;
                    end;
                end;

                local v66 = u59;

                if typeof(v66) == "table" then
                    for _, v in pairs(v66) do
                        v:Destroy();
                    end;
                else
                    local HolderImpact = game.Players.LocalPlayer.PlayerGui.MobileJunk:FindFirstChild("HolderImpact");

                    if HolderImpact then
                        HolderImpact:Destroy("");
                    end;
                end;

                local v67;

                if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u7 = true;
                    v67 = false;
                else
                    v67 = true;
                end;

                if not v67 then
                    return u63();
                end;

                if u46 == 1 then
                    u50.Size = UDim2.new(1, 0, 1, 0);
                    spawn(function() -- Line: 1137
                        -- upvalues: u11 (ref)
                        u11(1);
                    end);
                    local v68;

                    if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u7 = true;
                        v68 = false;
                    else
                        v68 = true;
                    end;

                    if not v68 then
                        return;
                    end;

                    dtwait(0.6);
                    local v69;

                    if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u7 = true;
                        v69 = false;
                    else
                        v69 = true;
                    end;

                    if not v69 then
                        return;
                    end;

                    game.Debris:AddItem(u50, 0.05);
                    u72("2");
                    u72("1after");
                    task.delay(0.17, function() -- Line: 1153
                        -- upvalues: u72 (ref)
                        u72("yer");
                    end);
                    local v70;

                    if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u7 = true;
                        v70 = false;
                    else
                        v70 = true;
                    end;

                    if not v70 then
                        return;
                    end;

                    dtwait(0.18);
                    local v71;

                    if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u7 = true;
                        v71 = false;
                    else
                        v71 = true;
                    end;

                    if not v71 then
                        return;
                    end;

                    task.spawn(function() -- Line: 1165
                        -- upvalues: u55 (ref), Color3_fromRGB (ref)
                        u55({
                            b = 0,
                            c = 0,
                            s = 0,
                            w = 0,
                            tc = Color3_fromRGB(255, 255, 255)
                        });
                        u55({
                            b = -2,
                            c = 15,
                            s = -1,
                            w = 0.017,
                            tc = Color3_fromRGB(255, 60, 60)
                        });
                        u55({
                            b = 2,
                            c = -15,
                            s = -1,
                            w = 0.017,
                            tc = Color3_fromRGB(255, 60, 60)
                        });
                        u55({
                            b = -2,
                            c = 6,
                            s = -1,
                            w = 0.017,
                            tc = Color3_fromRGB(255, 60, 60)
                        });
                        u55({
                            b = -7,
                            c = 0,
                            s = 0,
                            w = 0.017,
                            tc = Color3_fromRGB(255, 60, 60)
                        });
                        u55({
                            b = 5,
                            c = 0,
                            s = 0,
                            w = 0.017,
                            tc = Color3_fromRGB(255, 255, 255)
                        });
                        u55({
                            b = 0.07,
                            c = 0,
                            s = 0,
                            w = 0,
                            tc = Color3_fromRGB(255, 157, 157)
                        });
                    end);
                end;

                return u63();
            end, u60 and 60 or p57 or 21);
        end;

        task.delay(14, function() -- Line: 1190
            -- upvalues: u7 (ref), RealAnim (ref), Bind (ref), u33 (ref), u11 (ref)
            local v73;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v73 = false;
            else
                v73 = true;
            end;

            if not v73 then
                return;
            end;

            if not u33 then
                return;
            end;

            u11(0);
        end);
        task.delay(15.5, function() -- Line: 1202
            -- upvalues: u7 (ref), RealAnim (ref), Bind (ref), u72 (ref)
            local v74;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v74 = false;
            else
                v74 = true;
            end;

            if not v74 then
                return;
            end;

            u72("3", 25);
        end);
        local u75 = {};
        local u76 = {};

        local function parent(p77, p78) -- Line: 1214
            -- upvalues: u75 (copy), u76 (copy), u7 (ref), RealAnim (ref), Bind (ref), CleanupTable (ref), u54 (copy)
            local v79 = p78[tostring(p77)];

            if not v79 then
                return;
            end;

            if not u75[p78] then
                u75[p78] = {};
            end;

            if not u76[p78] then
                u76[p78] = {};
            end;

            for _, child in pairs(p77:GetChildren()) do
                local v80;

                if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u7 = true;
                    v80 = false;
                else
                    v80 = true;
                end;

                if not v80 then
                    return;
                end;

                local v81 = child:Clone();
                game.Debris:AddItem(v81, 23);
                table.insert(CleanupTable, v81);
                v81.Parent = v79;
                table.insert(u76[p78], v81);

                if v81:IsA("Trail") then
                    table.insert(u76[p78], v81);

                    if v81.Attachment0 and v81.Attachment1 then
                        u54[v81] = {
                            Attachment0 = v81.Attachment0.CFrame,
                            Attachment1 = v81.Attachment1.CFrame
                        };
                    end;
                end;
            end;

            if next(u54) then
                for i, v in pairs(u54) do
                    local v82;

                    if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u7 = true;
                        v82 = false;
                    else
                        v82 = true;
                    end;

                    if not v82 then
                        return;
                    end;

                    local Attachment0 = v.Attachment0;
                    local Attachment1 = v.Attachment1;

                    if i.Parent and i.Parent.Parent then
                        local v83 = i;

                        for _, descendant in pairs(p78:GetDescendants()) do
                            if descendant:IsA("Attachment") then
                                local CFrame2 = descendant.CFrame;

                                if CFrame2 == Attachment0 then
                                    v83.Attachment0 = descendant;
                                elseif CFrame2 == Attachment1 then
                                    v83.Attachment1 = descendant;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        local u84 = {};
        local u86 = u47.DescendantAdded:Connect(function(p85) -- Line: 1269
            -- upvalues: u84 (copy)
            if p85:IsA("ParticleEmitter") or (p85:IsA("Beam") or (p85:IsA("PointLight") or p85:IsA("Trail"))) then
                table.insert(u84, p85);
            end;
        end);

        local function _(p87) -- Line: 1275
            -- upvalues: u84 (copy)
            for _, v in pairs(u84) do
                v.Enabled = p87;
            end;
        end;

        u8._maid:give(u86);
        table.insert(CleanupTable, u86);
        task.delay(10, function() -- Line: 1284
            -- upvalues: u86 (ref)
            if u86 then
                return u86:Disconnect();
            end;
        end);

        for _, child in pairs(u47:GetChildren()) do
            local v88;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v88 = false;
            else
                v88 = true;
            end;

            if not v88 then
                return;
            end;

            local v89 = script.char:FindFirstChild((tostring(child)));

            if v89 then
                parent(v89, u47);
            end;
        end;

        for _, child in pairs(targChar:GetChildren()) do
            local v90;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v90 = false;
            else
                v90 = true;
            end;

            if not v90 then
                return;
            end;

            local v91 = script.vic:FindFirstChild((tostring(child)));

            if v91 then
                parent(v91, targChar);
            end;
        end;

        local function thingable(p92, p93, p94) -- Line: 1306
            -- upvalues: targChar (copy), u47 (copy), u76 (copy)
            local v95;

            if p92.Parent == targChar or p92.Parent == u47 then
                v95 = p92.Parent == targChar and targChar or u47;
            else
                v95 = p92;
            end;

            if v95 == u47 or v95 == targChar then
                local v96 = u76[v95];

                if v96 then
                    for _, v in pairs(v96) do
                        if p92 == v95 then
                            local v97;

                            if v:IsA(p94) or #v:GetChildren() <= 0 then
                                v97 = v;
                            else
                                v97 = v;

                                for _, descendant in pairs(v:GetDescendants()) do
                                    if descendant:IsA(p94) then
                                        descendant.Enabled = p93;
                                    end;
                                end;
                            end;

                            if v97:IsA(p94) then
                                v97.Enabled = p93;
                            end;
                        elseif v:IsDescendantOf(p92) then
                            if v:IsA("Beam") or (v:IsA("PointLight") or v:IsA("ParticleEmitter")) then
                                v.Enabled = p93;
                            elseif #v:GetChildren() > 0 then
                                for _, descendant in pairs(v:GetDescendants()) do
                                    if descendant:IsA("Beam") or (descendant:IsA("PointLight") or descendant:IsA("ParticleEmitter")) then
                                        descendant.Enabled = p93;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            else
                for _, descendant in pairs(v95:GetDescendants()) do
                    if descendant:IsA(p94) then
                        descendant.Enabled = p93;
                    end;
                end;
            end;
        end;

        thingable(u47, true, "Trail");
        local v98;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v98 = false;
        else
            v98 = true;
        end;

        if not v98 then
            return;
        end;

        local u99;

        if u33 then
            u99 = script.ScreenGui:Clone();
            local v100 = u99;
            game.Debris:AddItem(v100, 23);
            table.insert(CleanupTable, v100);
            u99.Parent = game.Players.LocalPlayer.PlayerGui;
            u8._maid:give(u99);
        else
            u99 = nil;
        end;

        task.spawn(function() -- Line: 1372
            -- upvalues: u33 (ref), dtwait (ref), u7 (ref), RealAnim (ref), Bind (ref), u99 (ref), TweenService (ref)
            if not u33 then
                return;
            end;

            dtwait(0.11);
            local v101;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v101 = false;
            else
                v101 = true;
            end;

            if not v101 then
                return;
            end;

            for _, descendant in pairs(u99:GetDescendants()) do
                TweenService:Create(descendant, TweenInfo.new(0.17, Enum.EasingStyle.Linear), {
                    ImageTransparency = 0
                }):Play();
            end;

            dtwait(1.4);
            local v102;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v102 = false;
            else
                v102 = true;
            end;

            if not v102 then
                return;
            end;

            for _, descendant in pairs(u99:GetDescendants()) do
                TweenService:Create(descendant, TweenInfo.new(0.45, Enum.EasingStyle.Linear), {
                    ImageTransparency = 1
                }):Play();
            end;

            dtwait(0.9);
            local v103;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v103 = false;
            else
                v103 = true;
            end;

            if not v103 then
                return;
            end;

            for _, descendant in pairs(u99:GetDescendants()) do
                TweenService:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                    ImageTransparency = 0
                }):Play();
            end;
        end);
        dtwait(0.3);
        local v104;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v104 = false;
        else
            v104 = true;
        end;

        if not v104 then
            return;
        end;

        for _, v in pairs(u76[u47] or {}) do
            for _, descendant in pairs(v:GetDescendants()) do
                local v105;

                if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u7 = true;
                    v105 = false;
                else
                    v105 = true;
                end;

                if not v105 then
                    return;
                end;

                if descendant:IsA("ParticleEmitter") and (descendant.Name == "Energy" or (descendant.Name == "Curse" or descendant.Name == "Ink1")) then
                    descendant.Enabled = true;
                end;
            end;
        end;

        PlayAttachment(u47["Right Arm"]["2"].Emit);
        local v106;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v106 = false;
        else
            v106 = true;
        end;

        if not v106 then
            return;
        end;

        local v107 = QuickWeld({
            FX = script_vfx.StepFx,
            Maid = u8._maid,
            P = u47.PrimaryPart,
            C0 = CFrame.new(-0.3, 3, -1.8)
        });
        game.Debris:AddItem(v107, 23);
        table.insert(CleanupTable, v107);
        PlayAttachment(v107);
        local u108 = script.cc:Clone();
        game.Debris:AddItem(u108, 20);
        u5 = u108;

        if u33 then
            u108.Parent = game.Lighting;
        end;

        u55 = function(p109) -- Line: 1437
            -- upvalues: u7 (ref), RealAnim (ref), Bind (ref), u108 (copy), dtwait (ref)
            local v110;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v110 = false;
            else
                v110 = true;
            end;

            if not v110 then
                return;
            end;

            u108.Brightness = p109.b;
            u108.Contrast = p109.c;
            u108.TintColor = p109.tc;
            u108.Saturation = p109.s;
            dtwait(p109.w);
        end;

        task.spawn(function() -- Line: 1449
            -- upvalues: u55 (ref), Color3_fromRGB (copy)
            u55({
                b = 0,
                c = 0,
                s = 0,
                w = 0,
                tc = Color3_fromRGB(255, 255, 255)
            });
            u55({
                b = -2,
                c = 15,
                s = -1,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = 2,
                c = -15,
                s = -1,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = -2,
                c = 6,
                s = -1,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = -7,
                c = 0,
                s = 0,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = 5,
                c = 0,
                s = 0,
                w = 0.017,
                tc = Color3_fromRGB(255, 255, 255)
            });
            u55({
                b = 0,
                c = 0,
                s = 0,
                w = 0,
                tc = Color3_fromRGB(255, 255, 255)
            });
        end);
        task.delay(1.9, function() -- Line: 1461
            -- upvalues: u7 (ref), RealAnim (ref), Bind (ref), u33 (ref), script_vfx (ref), CleanupTable (ref), workspace_Thrown (ref), u47 (copy), u8 (ref), TweenService (ref), dtwait (ref)
            local v111;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v111 = false;
            else
                v111 = true;
            end;

            if not (v111 and u33) then
                return;
            end;

            local v112 = script_vfx.ball:Clone();
            game.Debris:AddItem(v112, 23);
            table.insert(CleanupTable, v112);
            v112.Parent = workspace_Thrown;
            v112.CFrame = u47.PrimaryPart.CFrame * CFrame.new(0, 8.35, 0);
            u8._maid:give(v112);
            TweenService:Create(v112, TweenInfo.new(0.27, Enum.EasingStyle.Linear), {
                Transparency = 0.45
            }):Play();
            dtwait(1.05);
            local v113;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v113 = false;
            else
                v113 = true;
            end;

            if not v113 then
                return;
            end;

            TweenService:Create(v112, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                Transparency = 1
            }):Play();
        end);
        dtwait(2.1);
        local v114;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v114 = false;
        else
            v114 = true;
        end;

        if not v114 then
            return;
        end;

        if v48 then
            v48["1"].Enabled = true;
            v48["2"].Enabled = true;
        end;

        local v115 = script_vfx.JustFx:Clone();
        game.Debris:AddItem(v115, 23);
        table.insert(CleanupTable, v115);
        u8._maid:give(v115);
        v115.Parent = workspace_Thrown;
        v115.CFrame = u47.PrimaryPart.CFrame * CFrame.new(4.6, -2.3, -3.15) * CFrame.Angles(0, -0.5061454830783556, 0);
        v115.CFrame = v115.CFrame * CFrame.new(0, -0.6, -0.15) * CFrame.Angles(0.9599310885968813, 0, 0);
        Able({
            On = true,
            FX = v115
        });
        local v116;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v116 = false;
        else
            v116 = true;
        end;

        if not v116 then
            return;
        end;

        if u33 then
            TweenService:Create(u108, TweenInfo.new(0.15), {
                Brightness = 0,
                Contrast = 0.3,
                Saturation = 0.4,
                TintColor = Color3_fromRGB(88, 253, 255)
            }):Play();
            task.delay(0.15, function() -- Line: 1504
                -- upvalues: u7 (ref), RealAnim (ref), Bind (ref), TweenService (ref), u108 (copy), Color3_fromRGB (copy), dtwait (ref), u55 (ref)
                local v117;

                if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u7 = true;
                    v117 = false;
                else
                    v117 = true;
                end;

                if not v117 then
                    return;
                end;

                TweenService:Create(u108, TweenInfo.new(0.5), {
                    Brightness = 0.25,
                    Contrast = 0.125,
                    Saturation = 0.4,
                    TintColor = Color3_fromRGB(255, 255, 255)
                }):Play();
                dtwait(0.5);
                local v118;

                if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u7 = true;
                    v118 = false;
                else
                    v118 = true;
                end;

                if not v118 then
                    return;
                end;

                TweenService:Create(u108, TweenInfo.new(0.6), {
                    Brightness = 0.125,
                    Contrast = 0.125,
                    Saturation = 0.4,
                    TintColor = Color3_fromRGB(88, 253, 255)
                }):Play();
                dtwait(0.6);
                local v119;

                if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u7 = true;
                    v119 = false;
                else
                    v119 = true;
                end;

                if not v119 then
                    return;
                end;

                u55({
                    b = 0,
                    c = 0,
                    s = 0,
                    w = 0,
                    tc = Color3_fromRGB(255, 255, 255)
                });
            end);
        end;

        dtwait(0.45);
        local v120;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v120 = false;
        else
            v120 = true;
        end;

        if not v120 then
            return;
        end;

        for _, v in pairs(u84) do
            v.Enabled = true;
        end;

        u47["Right Arm"]["2"]["1"].fire.Enabled = true;
        PlayAttachment(u47["Right Arm"]["2"].Emit2);
        spawn(function() -- Line: 1535
            -- upvalues: dtwait (ref), u7 (ref), RealAnim (ref), Bind (ref), u72 (ref)
            dtwait(0.715);
            local v121;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v121 = false;
            else
                v121 = true;
            end;

            if not v121 then
                return;
            end;

            u72("1");
        end);
        dtwait(0.8);
        local v122;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v122 = false;
        else
            v122 = true;
        end;

        if not v122 then
            return;
        end;

        Able({
            On = false,
            FX = v115
        });

        if v48 then
            v48["1"].Enabled = false;
            v48["2"].Enabled = false;
        end;

        dtwait(2.1);
        local v123;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v123 = false;
        else
            v123 = true;
        end;

        if not v123 then
            return;
        end;

        if v48 then
            v48["1"].Enabled = true;
            v48["2"].Enabled = true;
        end;

        for _, v in pairs(u84) do
            v.Enabled = false;
        end;

        thingable(targChar.Torso, true);
        local v124;

        if u33 then
            v124 = QuickWeld({
                FX = script_vfx.Beam1,
                Maid = u8._maid,
                P = u47.PrimaryPart,
                C0 = CFrame.new(-2.481, 0.9, -2.787) * CFrame.Angles(0, 0, 0.08726646259971647)
            });
            game.Debris:AddItem(v124, 23);
            table.insert(CleanupTable, v124);
            thingable(v124.Attachment1, true, "Beam");
        else
            v124 = nil;
        end;

        local v125;

        if u33 then
            v125 = QuickWeld({
                FX = script_vfx.Backgound,
                Maid = u8._maid,
                P = u47.PrimaryPart,
                C0 = CFrame.new(-8.595, 9.751, -10.126) * CFrame.Angles(0.2543468318931337, 0.08677777040915807, -0.46420522115293184)
            });
            game.Debris:AddItem(v125, 23);
            table.insert(CleanupTable, v125);
            Able({
                On = true,
                FX = v125
            });
            v125.Transparency = 0;
        else
            v125 = nil;
        end;

        dtwait(2.8);
        local v126;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v126 = false;
        else
            v126 = true;
        end;

        if not v126 then
            return;
        end;

        if v124 then
            thingable(v124, false, "Beam");
            v124.Bttachment2.Beam4.Enabled = true;
        end;

        if v125 then
            v125.Transparency = 1;
            Able({
                On = false,
                FX = v125
            });
        end;

        u55({
            b = 0,
            c = 0,
            s = 0,
            w = 0,
            tc = Color3_fromRGB(255, 178, 147)
        });
        thingable(targChar.Head, true);
        task.delay(0.28, function() -- Line: 1607
            -- upvalues: TweenService (ref), u108 (copy)
            TweenService:Create(u108, TweenInfo.new(0.5), {
                Contrast = 0.2,
                Brightness = u108.Brightness,
                Saturation = u108.Saturation,
                TintColor = u108.TintColor
            }):Play();
        end);
        local v127;

        if u33 then
            v127 = QuickWeld({
                FX = script_vfx.Backgound2,
                Maid = u8._maid,
                P = u47.PrimaryPart,
                C0 = CFrame.new(-8.595, 9.751, -10.126) * CFrame.Angles(0.2543468318931337, 0.08677777040915807, -0.46420522115293184)
            });
            game.Debris:AddItem(v127, 23);
            table.insert(CleanupTable, v127);
            v127.Transparency = 0;
        else
            v127 = nil;
        end;

        dtwait(0.6);
        local v128;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v128 = false;
        else
            v128 = true;
        end;

        if not v128 then
            return;
        end;

        PlayAttachment(targChar.Head);
        dtwait(0.35);
        local v129;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v129 = false;
        else
            v129 = true;
        end;

        if not v129 then
            return;
        end;

        thingable(u47.Head, true);
        local v130 = QuickWeld({
            FX = script_vfx.BlackFlashFx,
            Maid = u8._maid,
            P = u47.PrimaryPart,
            C0 = CFrame.new(1.505, 0, 4.382)
        });
        game.Debris:AddItem(v130, 23);
        table.insert(CleanupTable, v130);
        Able({
            On = true,
            FX = v130
        });
        dtwait(0.08);
        local v131;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v131 = false;
        else
            v131 = true;
        end;

        if not v131 then
            return;
        end;

        if v124 then
            thingable(v124, false, "Beam");
            v124.Bttachment2.Beam1.Enabled = true;
            v124.Bttachment2.Beam2.Enabled = true;
            v124.Bttachment2.Beam3.Enabled = true;
        end;

        TweenService:Create(u108, TweenInfo.new(0.08), {
            Brightness = u108.Brightness,
            Contrast = u108.Contrast,
            Saturation = u108.Saturation,
            TintColor = Color3_fromRGB(255, 145, 145)
        }):Play();
        dtwait(1.62);
        local v132;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v132 = false;
        else
            v132 = true;
        end;

        if not v132 then
            return;
        end;

        if v124 then
            thingable(v124, false, "Beam");
            v124.Bttachment2.Beam5.Enabled = true;
            v124.Bttachment2.Beam7.Enabled = true;
            v124.Bttachment2.Beam6.Enabled = true;
        end;

        TweenService:Create(u108, TweenInfo.new(0.08), {
            Brightness = u108.Brightness,
            Contrast = u108.Contrast,
            Saturation = u108.Saturation,
            TintColor = Color3_fromRGB(255, 178, 147)
        }):Play();
        task.delay(2.17, function() -- Line: 1663
            -- upvalues: u7 (ref), RealAnim (ref), Bind (ref), TweenService (ref), u108 (copy), Color3_fromRGB (copy)
            local v133;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v133 = false;
            else
                v133 = true;
            end;

            if not v133 then
                return;
            end;

            TweenService:Create(u108, TweenInfo.new(0.08), {
                Brightness = u108.Brightness,
                Contrast = u108.Contrast,
                Saturation = u108.Saturation,
                TintColor = Color3_fromRGB(255, 145, 145)
            }):Play();
        end);
        dtwait(2.96);
        local v134;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v134 = false;
        else
            v134 = true;
        end;

        if not v134 then
            return;
        end;

        local function tweenscale(p135) -- Line: 1674
            -- upvalues: u7 (ref), RealAnim (ref), Bind (ref), TweenService (ref), dtwait (ref)
            for _, descendant in pairs(p135:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    task.spawn(function() -- Line: 1677
                        -- upvalues: u7 (ref), RealAnim (ref), Bind (ref), TweenService (ref), descendant (copy), dtwait (ref)
                        local v136;

                        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u7 = true;
                            v136 = false;
                        else
                            v136 = true;
                        end;

                        if not v136 then
                            return;
                        end;

                        TweenService:Create(descendant, TweenInfo.new(0.49, Enum.EasingStyle.Linear), {
                            TimeScale = 0.1
                        }):Play();
                        dtwait(0.72);
                        local v137;

                        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u7 = true;
                            v137 = false;
                        else
                            v137 = true;
                        end;

                        if not v137 then
                            return;
                        end;

                        TweenService:Create(descendant, TweenInfo.new(0.49, Enum.EasingStyle.Linear), {
                            TimeScale = 1
                        }):Play();
                    end);
                end;
            end;
        end;

        tweenscale(v130);
        tweenscale(targChar.Torso);
        tweenscale(Camera);
        local v138;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v138 = false;
        else
            v138 = true;
        end;

        if not v138 then
            return;
        end;

        dtwait(0.47);
        local v139;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v139 = false;
        else
            v139 = true;
        end;

        if not v139 then
            return;
        end;

        if v127 and (v127.Parent and u33) then
            v127.Transparency = 1;
        end;

        if v124 and v124.Parent then
            thingable(v124, false, "Beam");
        end;

        thingable(u47.Head, false);
        thingable(targChar.Head, false);
        thingable(v130, false, "Beam");
        dtwait(1.18);
        local v140;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v140 = false;
        else
            v140 = true;
        end;

        if not v140 then
            return;
        end;

        Able({
            On = false,
            FX = v130
        });
        thingable(targChar.Torso, false);
        task.spawn(function() -- Line: 1724
            -- upvalues: u33 (ref), u55 (ref), Color3_fromRGB (copy), dtwait (ref), u7 (ref), RealAnim (ref), Bind (ref), TweenService (ref), u108 (copy)
            if not u33 then
                return;
            end;

            u55({
                b = 0,
                c = 0,
                s = 0,
                w = 0,
                tc = Color3_fromRGB(255, 255, 255)
            });
            u55({
                b = -2,
                c = 15,
                s = -1,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = 2,
                c = -15,
                s = -1,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = -2,
                c = 6,
                s = -1,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = -7,
                c = 0,
                s = 0,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = 5,
                c = 0,
                s = 0,
                w = 0.017,
                tc = Color3_fromRGB(255, 255, 255)
            });
            u55({
                b = 0.07,
                c = 0,
                s = 0,
                w = 0,
                tc = Color3_fromRGB(255, 157, 157)
            });
            u55({
                b = -2,
                c = 15,
                s = -1,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = 2,
                c = -15,
                s = -1,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = -2,
                c = 6,
                s = -1,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = -7,
                c = 0,
                s = 0,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            u55({
                b = 5,
                c = 0,
                s = 0,
                w = 0.017,
                tc = Color3_fromRGB(255, 255, 255)
            });
            u55({
                b = 2,
                c = -15,
                s = -1,
                w = 0.017,
                tc = Color3_fromRGB(255, 60, 60)
            });
            dtwait(0.27);
            local v141;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v141 = false;
            else
                v141 = true;
            end;

            if not v141 then
                return;
            end;

            TweenService:Create(u108, TweenInfo.new(0.32), {
                Brightness = 0,
                Contrast = 0.2,
                Saturation = 0,
                TintColor = Color3_fromRGB(255, 76, 76)
            }):Play();
            dtwait(0.32);
            local v142;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v142 = false;
            else
                v142 = true;
            end;

            if not v142 then
                return;
            end;

            TweenService:Create(u108, TweenInfo.new(0.25), {
                Brightness = 0,
                Contrast = 0.2,
                Saturation = 0,
                TintColor = Color3_fromRGB(255, 255, 255)
            }):Play();
        end);
        dtwait(0.1);
        local v143;

        if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u7 = true;
            v143 = false;
        else
            v143 = true;
        end;

        if not v143 then
            return;
        end;

        thingable(u47, false, "Trail");
        task.delay(1, function() -- Line: 1764
            -- upvalues: u7 (ref), RealAnim (ref), Bind (ref), u99 (ref), TweenService (ref)
            local v144;

            if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u7 = true;
                v144 = false;
            else
                v144 = true;
            end;

            if not v144 then
                return;
            end;

            if u99 then
                for _, descendant in pairs(u99:GetDescendants()) do
                    local v145;

                    if u7 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u7 = true;
                        v145 = false;
                    else
                        v145 = true;
                    end;

                    if not v145 then
                        return;
                    end;

                    TweenService:Create(descendant, TweenInfo.new(0.8, Enum.EasingStyle.Linear), {
                        ImageTransparency = 1
                    }):Play();
                end;
            end;
        end);
        dtwait(0.5);

        if not (v48 and v48.Parent) then
            return;
        end;

        v48:Destroy("");

        if u5 then
            game.Debris:AddItem(u5, 0.25);
            game:GetService("TweenService"):Create(u5, TweenInfo.new(0.25), {
                Contrast = 0,
                Saturation = 0,
                Brightness = 0,
                TintColor = Color3.fromRGB(255, 255, 255)
            }):Play();
        end;
    end);
    wait(22);

    if not u10 then
        u10 = true;

        if u9 then
            u9:Disconnect();
        end;

        u8._maid:doCleaning();
    end;

    Able({
        On = false,
        FX = Camera
    });
end;

return v1;