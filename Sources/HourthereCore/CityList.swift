/// Cities by the number of people in them, made by `tools/cities.swift` from GeoNames, CC BY 4.0.
/// Each line has the name, the country, the region, the time zone and other names.
enum CityList {
  static let text = """
    Shanghai;CN;;Asia/Shanghai;gaa ding,ka ting,sha,sanchajus,sangaj,sangay,sanghaj,sanghay,sanhaja,sanhajo,sanxay,schanghai,seung hoi,shang-hai,shang-hai-shih,shangai,shangaj,shanghai city,shankhaj,shanxay,sheung hoi,sjanghae,sjanghai,sjanghæ,szanghaj,thuong hai,xangai,cankay,sanghae,sanghai,seiynghi,shang hai,shang hai shi,shanghay,shanghhay,shanhai,shnghay,zhong guo shang hai
    Chongqing;CN;;Asia/Shanghai;ckg,cql,cchung-cching,chongking,chongqing - zhong qing,chongqing shi,chuncin,chungking,congcing,congcingas,congcingo,csungking,cuncjina,cunkinq,pa-hsien,trung khanh,tshung-khin,tsjoengking,yu-chou,yuzhou,cankim,caungakiga,ceancin,chng ching,chungching si,chwng kng,chwng kyng,chwngchng,congachinga,congkinga,conkin,tshwnghtshyngh,zhong qing,zhong qing shi
    Chengdu;CN;;Asia/Shanghai;ctu,ccheng-tu,cendu,cengdu,cengduo,chehndu,chendu,chengdu shi,chundu,csengtu,cwngzduh,hua-yang,sang-tu-su,seng-to-chhi,sing-du,thanh do,thanh đo,tianfu,tin fu,txengdu,cengadu,centu,chantu,cheing tu,cheng dou,cheng dou shi,cheongdu si,chng dw,chngdw,chyngdw,tian fu,tshnghdw,zngdw
    Beijing;CN;;Asia/Shanghai;bjs,bac kinh,baek-ging,baekging,bak ging,bak ping,behehzhin,beijing city,beijing shi,beising,beixin,bejdzing,bejing,beyjing,beȝcinȝ,dai dou,pechin,pechino,pechinu,pechinum,pecinum,pei-ching,pei-ching-shih,peken,pekin,pekina,pekinas,peking,pekini,pekino,peping,pequim,pequin,pet-kin,peycing,pikkin,yin ging,bei jing,bei jing shi,beidjin,bijiga,bijing,bijinga,bkyn,buggyeong,byjng,bykyn,byyzsyng,pakking,peyjin,pkn
    Guangzhou;CN;;Asia/Shanghai;can,cantao,canton,fan-yu,guanchjou,guanchzhou,guanczou,guandzhou,guandzou,guangdzou,guangdzov,guangjow,guangsu,guangzhou shi,guanzhou,guong-ciu,gvangjcouh,gwong zau,hiroshu,kanton,kantono,kng-chiu-chhi,kong-chu-su,koshu,kouang-chou,kuang-chou,kuang-chou-shih,kwang-chowfu,kwangchow,kwangtsjou,kwong chau,puyun,quancheum,quancjou,quang chau,shengcheng,ghwanzw,guang zhou,guang zhou shi,guanjou,guyanjho,gvanjea,gwang jw,gwangjeou,gwangjeou si,gwangzhw,kantwn,kuvanco,kvangacau,kwang cow,shynyang
    Shenzhen;CN;;Asia/Shanghai;chhum-chun-su,pao-an,pao-an-hsien,szx,sam zan,sen-cen,sencjen,sencsen,sendzenas,senjeno,senzden,senzen,sham chan,sham chun,sham chun hu,shen-chen,shen-chun,shendzen,shenzen,shiem chun,shumchun,shundzhun,tham quyen,tschhimtschun,bao an,cenccen,sainazaina,sein cein,senacena,sencena,senjhena,seonjeon si,shen zhen,shen zhen shi,shensen shi,shynzhyn,shynzyn,simcheon,xin an
    Kinshasa;CD;;Africa/Kinshasa;fih,kincasa,kinchasa,kinchassa,kinsas,kinsasa,kinsaso,kinshase,kinsjasa,kinszasa,kinxasa,leopoldstad,leopoldville,quinxassa,jin sha sa,jin xia sha,kin cha sa,kinasasa,kinsaca,kinsyasa,knshasa,kynshasa,lei bao cheng
    Istanbul;TR;;Europe/Istanbul;bizanc,byuzandion,byzance,byzantion,byzantium,byzanz,carigrad,constantinoble,constantinopla,constantinople,constantinopolen,constantinopoli,constantinopolis,costantinopoli,estambul,ist,istamboul,istambul,istambuł,istampoul,istanbu,isztambul,konstantinapoly,konstantinopel,konstantinopol,konstantinopolo,konstantinoupoli,konstantinoupolis,kostandnupolis,kustantiniyah,micklagard,mikligardur,mikligarður,stambol,stamboul,stambul,stambula,stambuł,tsarigrad,vyzantio,astanbwl,astnbwl,bijantium,byuzantion,byzntywn,isatambula,iseutanbul,istambula,isutanburu,yi si tan bao,yi si tan bu er,ystanbul
    Lagos;NG;;Africa/Lagos;eko,los,lacupolis,lagas,lagos shaary,lagosa,lagosas,lagoso,laguosos,laqos,logos,la ge si,lageas,laghws,lagoseu,lagosi,laguseu,lagws,lajws,lakos,legosa,lek xs,ragosu
    Ho Chi Minh City;VN;;Asia/Ho_Chi_Minh;cathair ho chi minh,cidade de ho chi minh,ciudad ho chi minh,gia gjinh,hcm city,hcmc,hcmv,hcm,ho chi minh,ho chi minh ville,ho chi minh-borg,ho chi minh-byen,ho chi minh-staden,ho chi minhin kaupunki,ho chi minhstad,ho ci minovo mesto,ho si min,ho si min grad,ho si minh-varos,ho-chi-minh-stadt,ho-chi-minh-ville,ho-ci-min-urbo,hociminovo mesto,hosimin,hosimina,hosiminh,khashymin,kho shi min,khoshimin,kota ho chi minh,sgn,sai gon,saigon,sajgon,sayqon,tp ho chi minh,tphcm,thanh pho ho chi minh,hochimin,hochimin shi,hojjimin,hu zhi ming shi,mdynt hw tshy mynh,saygwn
    Tianjin;CN;;Asia/Shanghai;tsn,tchien-tin,thien tan,thien-tsin,tiandzinas,tianjin shi,tianjing,tiantzin,tiencin,tiencsin,tiendzin,tientsin,tjandzin,tjandzina,tjangino,tjencin,tyantszin,cheonjin,theiyn cin,tian jin,tian jin shi,tiyanajina,tiyanijini,tiyanjin,tyanjina,tyanjn,tyanjyn,tyenjin si
    Wuhan;CN;;Asia/Shanghai;bu-han-chhi,gouchan,owhan,u-hang,uhan,uhana,uhanas,ukhan,uxan,vu han,vu-hon-su,vuhan,vuhani,vuhano,vujhan,vukhan,wuh,wu-chan,wu-han-shih,wuhan shi,uhan si,ukhani,uuxan,vuhana,vukan,vukhana,whan,wu han,wu han shi,wwhan,xu han
    Lahore;PK;;Asia/Karachi;lhe,lachori,lahaur,lahor,lahora,lahoras,lahorium,lahoro,lakhor,lohur,la h xr,la he er,lahaura,laholeu,lahori,lahwr,lakur,rahoru
    Xi’an;CN;;Asia/Shanghai;hsi gnan fu,hsi-an,hsi-an-shih,hsi-ching,hsi-ching-shih,hsingan,sia,si-gan-fu,sian,siana,sianas,sianfu,siano,siking,singan,singano,sjan,tay an,xiy,xian,jiyana,shyan,si xan,sian si,siyani,syan,xi an,xi an shi
    Mumbai;IN;;Asia/Kolkata;asumumbay,bom,bombai,bombaim,bombaj,bombay,bombaya,bombej,bombejus,bumbaj,dakbayan sa bombay,lungsod ng mumbai,moembaai,mumbaj,mumbaja,mumbajo,mumbajus,mumbay,numbai,vomvai,bmbyy,bwmbay,meng mai,mmbay,mmbyy,mum bi,mumpai,munbai,mwmbay,mwmbyy,mymbais
    São Paulo;BR;;America/Sao_Paulo;sao,sampa,san paolo,san paul ed brasil,san paulas,san paulo,san paulu,san paulu du brasili,san pauluw,san pawlo,san polo del braxil,san poulo,san poło del braxil,san-paulo,san-paulu,sanpaulu,sao paolo,sao paulo capital,saun paulu,sawo palo,urbs paulistana,cavo pavulo,sangpaollo,sangpaollu,sangpaullo,sangpaullu,sanpauro,savea pealea,savo palo,saw bawlw,saw palw,saw pawlw,saw pwlw,saywpaywlw,sea pea lu,sheng bao luo
    Mexico City;MX;;America/Mexico_City;cdmx,cidade de mexico,cidade do mexico,cita du messicu,citta del messico,ciudad mexico,ciudad de mejico,ciudad de mexico,ciutat de mexic,grad mexico,lungsod ng mexico,mex,mehiko,mekhiko,meksikas,meksiko,meksiko siti,meksikurbo,meksyk,mexico,mexico df,mexico distrito federal,mexico by,mexico-stad,mexicopolis,mexiko,mexiko hiria,mexiko-stadt,mexikoborg,nkoyo,pole tou mexikou,valle de mexico,mdynt mksykw,megsiko si,megsikositi,mekishikoshiti,meksikositi,mkzykw,mkzykwsyty,mo xi ge cheng,mqsyqw syty
    Hangzhou;CN;;Asia/Shanghai;chang-cou,hgh,hancheum,hanchow-fu,hanczou,handzou,hang,hang chau,hang-chiu-chhi,hang-chou,hang-chou-shih,hang-hsien,hangchow,hangcsou,hangdzou,hanggouo,hangtsjou,hangzcouh,hangzhou city,hangzhou shi,hong-chu-su,hong-ciu,khanchzhou,khandzhou,khangdzou,khangzhou,khanzhou,xanchjou,xangzhou,hang cow,hang zhou,hang zhou shi,hangacau,hanghtshw,hangjeou,hangjeou si,hangju,hangzhw,hanjha,hannaco,kancu
    Karachi;PK;;Asia/Karachi;carachi,khi,karaaji,karaces,karachy,karaci,karacio,karacis,karacsi,karaczi,karanchi,karasi,karatschi,karatsi,karatsji,karatxi,karochi,keraci,kurrachee,kurrachi,ka la qi,ka ra ci,kalachi,karaaci,karacci,karatshy,ke la chi,krachy,kratshy,pechs
    Delhi;IN;;Asia/Kolkata;del,daehli,dehli,delchi,delhio,deli,delis,delkhi,dellium,dilhi,dilli,dahli,faritani delhi,new delhi,old delhi,sahdzahanabad,stare deli,de li,dehali,delli,deri,dhilli,dhly,dhly qdym,dili,dlhy,dly,dylhy,tilli
    Moscow;RU;;Europe/Moscow;mow,maeskuy,maskav,maskava,maskva,mat-xco-va,matxcova,mosca,moscfa,moscha,mosco,moscou,moscova,moscovo,moscoƿ,moscu,moscua,moskva,moska,moskau,mosko,moskokh,moskou,moskov,moskova,moskovu,moskow,moskowa,mosku,moskua,moskuas,moskvo,moskwa,moszkva,muskav,musko,masko,maskw,mo si ke,moseukeuba,mosukuwa,mskw,mwskva,mwskw,mwsqbh,mx s ko
    Dhaka;BD;;Asia/Dhaka;dac,daaka,daca,dacca,daka,dakah,dakk,dakka,dakkae,dakke,dako,deka,dgaka,mujib city,ntaka,ntakka,da ka,dhakka,dka,takka,thaka
    Seoul;KR;;Asia/Seoul;hanyang,sel,seoel,seol,seoul-si,seuel,seul,seula,seulas,seulo,seulum,siul,soeul,sol,soul,sye-ul,syou-ouen,szoeul,szoul,wang-ching,wo-jo,ciyol,gyeongseong,han-yang,hanseong,saul,seoulsi,seoulteugbyeolsi,seuli,shou er,shou er te bie shi,siyola,sola,souru,souru te bie shi,sywl
    Harbin;CN;;Asia/Shanghai;cap nhi tan,charbin,charbinas,charmpin,hrb,ha-erh-pin,ha-erh-pin-shih,harbin shi,harbin-chhi,harbina,harbino,harbinq,kharbin,lungsod ng harbin,pin-chiang,pin-chiang-hsien,pinkiang,xarbin,ha er bin,ha er bin shi,ha-eolbin si,har bin,harabina,harbn,harbyn,haribini,harpina,harubin,harubin shi,hrbyn,kharbini
    Tokyo;JP;;Asia/Tokyo;edo,tyo,tochiu,tocio,tokija,tokijas,tokio,toquio,dokyo,dong jing,dong jing dou,dong-gyeong,tokeiyw,tokkiyo,twkyw,twqyw
    Dongguan;CN;;Asia/Shanghai;deng-uang,dongguan city,dongwen shehiri,dunguan,gjong hoan,ntonkouan,tong-koan-chhi,tung-kon-su,tung-kuan,tungkuan,tungkun,xho,dong guan,dong guan shi,dong wan shi,dung-gwan si,dwnghqwan,dwngwan,tonkuvan
    Cairo;EG;;Africa/Cairo;al qahirah,cai,caire,cairu,cairus,el caire,el cairo,el kahira,el kahirah,el-qahira,gahire,il cairo,kaherah,kahira,kahirae,kahire,kair,kaira,kairas,kairo,kajro,kayro,le caire,lo cayiro,lungsod ng cairo,masr,misr,o cairo,alqahrt,kai luo,kailo,kayaro,keyro,khiro,qahrh,qhyr
    Hefei;CN;;Asia/Shanghai;che-fej,chefei,hfe,hak-bui,hap-pui-chhi,hefei shi,hefej,hefejo,hefejus,hefey,heyfey,ho-fei,ho-fei-hsien,ho-fei-shih,hofej,hop phi,hozfeiz,khefej,khehfehj,khufej,lu-chou,luchow,luchowfu,lunchow,haphai,he fei,he fei shi,heopei si,hexfey,hfyy,khfy
    Johannesburg;ZA;;Africa/Johannesburg;egoli,giochanesmpournk,igoli,ijohannesburg,ioannesburgum,jnb,joanesburgo,joburg,joganesburg,jogannesburg,johanesburgas,johanesburgo,johannesarborg,johannesbourg,johannesburga,johannesburgo,johannesburgu,jokhanesburg,jokhanezburg,jokhannesburg,xohanesburgo,yohannesburg,yohannesburq,yok-hon-ni-su-pau,yoxannesburg,cohannes beirk,iohanesburgi,johanesabarga,johanisabaraga,johannesbarga,johansabarga,jokanasperk,jwhansbrgh,jwhansbrj,yohaneseubeogeu,yohanesuburugu,yue han nei si bao,yue han ni si bao,ywhnsbwrg,zhwhansbwrg
    Weifang;CN;;Asia/Shanghai;duy phuong,i-hng-chhi,vehjfan,vejfan,vejfang,wef,wei,wei-fang-shih,wei-hsien,wej-fang,i fang shi,wei fang,wei fang shi,weipang si,wyfang
    Nanjing;CN;;Asia/Shanghai;nkg,nam kinh,nam-kin-su,namkin,nan-ching,nan-ching-shih,nanchino,nanchinum,nandzing,nandzjina,nang-ging,nanjing shi,nankijn,nankin,nankinas,nanking,nankingo,nanquim,nanquin,nanzging,hnan cing,namgyeong,nan jing,nan jing shi,nanajiga,nanajim,nanajinga,nancin,nanjina,nanjing si,nanjinga,nanjng,nanjyng,nanjyngh,nnjng
    Shenyang;CN;;Asia/Shanghai;moukden,mukden,she,sen-jang,senjana,senjang,senjangas,senjango,senyanq,shen-yang-hsien,shen-yang-shih,shengking,shenjang,shenyan,shenyang shi,shunjan,sim-iong-chhi,sing-iong,sjenyang,swnjyangh,tham duong,cenyan,chen yang,chen yang shi,sein hyang,senayanga,seon-yang,seon-yang si,shen yang,shen yang shi,shnyang,shnyangh,shyn yang,shynyang,sim-yang
    Foshan;CN;;Asia/Shanghai;fuo,fachan,fak san,fatshan,fo shan,fo-san,fo-shan-chen,fo-shan-shih,fosan,fosanas,foshan city,fosjan,fu-shan-chen,fuk shan,fut shan,fut-san-su,hotokeyama,huk-sang,hut-san-chhi,namhoi,nan-hai,nanhai-hsien,nanhoi,nom hoy,phat son,fo shan shi,fu shan,fu shan shi,fwshan,pocan,posan si
    London;GB;;Europe/London;ilondon,lon,lakana,landan,landen,ljondan,llundain,lodoni,londain,londan,londar,londe,londen,londin,londinium,londino,londn,london osh,londona,londonas,londoni,londono,londons,londonu,londra,londres,londrez,londri,londro,londye,londyn,lonn,lonton,lontoo,lontra,loundres,luan gjon,lun-tun,lunden,lundra,lundun,lundunir,lung-dung,lunnainn,lunnin,lunnon,luan đon,ranana,ilantan,ladana,landana,leondeon,lndn,lun dui,lun dun,lwndwn,lxndxn,rondon,łondra
    New York;US;New York;America/New_York;new york city,aebura,bandar raya new york,big apple,cathair nua-eabhrac,city of new york,eabhraig nuadh,efrog newydd,evrek nowydh,ga-no-no,kanono,kota new york,lungsod ng new york,nyc,nea yorke,nei yarrick schtadt,neu amsterdam,neu jorck,new amsterdam,new orange,new yorc,new york stad,new york borg,new york kenti,new york-borg,new yorke,new yorku,niujorkas,nju jork,njujork,nouvelle yorck,nouvieau york,nov-jorko,nova amsterda,nova iorque,nova york,nova-york,novjorko,novum eboracum,nowy jork,nua-eabhrac,nueva york,nujorka,nuova york,nyja jorvik,nyu york shehiri,thanh pho new york,the big apple,york berri,manhattan,niu yue,niu yue shi,niyuyark nakaram,nkhr niwyxrk,nyuyog,nyuyog si,nyuyoku,nyw ywrq,nywywrk
    Jakarta;ID;;Asia/Jakarta;batavia,big durian,cakarta,daerah khusus ibukota jakarta,djakarta,djogkarta,dki jakarta,dzakarta,dzhakarta,dzhakartae,gakarto,giacarta,iacarta,jkt,jacarta,jakarte,jayakarta,jogkarta,koningin van het oosten,new york van java,nga-ka-that su-tu thit-khi,sakata,sunda kelapa,sundapura,tzakarta,xacarta,xhakarta,yajgyadaz,yakarta,zhakarta,ba da wei ya,batavuia,jakaleuta,jakarata,jakartta,jakaruta,jkarta,wu jiao wei,ya jia da,ye jia da
    Bengaluru;IN;;Asia/Kolkata;blr,bangalor,bangalore,bangalore city,bangalur,bangaluri,bengalour,bengaluras,bengaluro,bengalurus,baeng-geollo,bagalaura,ban jia luo er,bang kha l xr,bang-galloleu,bangalaura,bangalora,bangalura,bangaroru,beng-gallulu,bengalora,benguluru,bnghalwr,bnglwr,bynglwr,penkalur
    Jinan;CN;;Asia/Shanghai;ca-nang,che-lam-chhi,chi-nam-su,chi-nan,chi-nan-shih,cijnanz,cinanum,csinan,dzinan,dzinanas,dzjinana,ginano,jinan shi,szinan,tna,te nam,ti-nan,tsi-nan-fu,tsinah,tsinan,tzinan,ci hnan,cinana,ji nan,ji nan shi,jinan si,jinana,jinani,jnan,jynan
    Hanoi;VN;;Asia/Bangkok;anoi,anoy,ganoj,han,ha noi,ha nui,hanoj,hanoja,hanojo,hanojus,hanoy,ho-nui-su,ke cho,kecho,keicho,kescio,khanoj,thang long,hanwy,hanxy,he nei,he nei shi,hyanaya,khanwy
    Taipei;TW;;Asia/Taipei;gjai bac,kota taipei,pan kiao,tpe,taibei shi,taibei shih,taibejus,taipe,taipeh,taipeia,taipeium,taipejus,tajbehj,tajbej,tajpej,tajpeo,tayipeh,taypey,tchaj-pej,tai bei,tai bei shi,taibei,taibei si,taippei,taybyh,thipe
    Lima;PE;;America/Lima;lim,limae,limaq,lime,limma,limo,lioma,lungsod ng lima,li ma,lyma,lymh,rima
    Bogotá;CO;;America/Bogota;bog,bagata,bogot,bogoto,boqota,buoguota,mponkota,santa-fe-de-bogota,santafe de bogota,wukuta,beageatta,bo ge da,bokota,bwghwta,bwgwta,bwgwth,bwjwta,pokotta
    Dalian;CN;;Asia/Shanghai;dlc,dairen,dalian city,dalian shi,dalny,lu-ta,lu-ta-shih,lueda,lueta,luta,luda,ntalian,ta-lien,ta-lien-shih,da lian,da lian shi,daelyeon,dalyan,dalyen si,lu da,ta heliyn
    Hong Kong;HK;;Asia/Hong_Kong;gankong,gon kong,gonkong,hkg,heung gong,hiong-geng,hongkong,honkong,honkongo,khongkong,khonkong,victoria,xianggang,ankan,hamga kamga,hanakana,hang kang,hang kang nagaram,hangakanga,hankam,heankean,hng kng,hongakonga,honkongu,hwng kwng,hwng qwng,hwngh kwngh,hwnj kwnj,hxngkng,shyanggang,xiang gang
    Baghdad;IQ;;Asia/Baghdad;bgw,bagda,bagdad,bagdadas,bagdado,bagdat,bagdate,bagdatum,bagdod,beghdad,bexda,lungsod ng baghdad,ba ge da,bagadada,bageudadeu,bagudado,bghdad,paktat
    Wuzhong;CN;;Asia/Shanghai;uchzhun,uchzhunpu,wu-chung,wu-chung-pao,wu-chung-shih,wuzhong xian,wuzhong zhen,wu zhong,wu zhong shi,wu zhong zhen
    Qingdao;CN;;Asia/Shanghai;cching-tao,chheng-to-chhi,chindao,ching-do,cindao,cingdao,cjindao,csingtao,qingdao shi,sindao,tao,thanh gjao,tsingtao,tsingtau,ching tea,chingdao si,chyngdaw,kuyintavo,qing dao,qing dao shi,tshynghdaw
    Tehran;IR;;Asia/Tehran;thr,taekhran,tahran,techerane,teera,teerao,tegeran,teheran,teherana,teheranas,teherano,tehrano,tekheran,de hei lan,teharan,teharana,tehelan,teirani,thran,thrn,thrwn,tihran
    Yantai;CN;;Asia/Shanghai;chefoo,chifu,ian-tai-chhi,ieng-dai,jantai,jantaj,jen-tchaj,ynt,yen gjai,yen đai,yan tai,yan tai shi,yantay,yantayy,yentai si,yeondae,yeontae
    Hyderabad;IN;;Asia/Kolkata;bhaganagar,hyd,haidarabadas,haiderabad,hajdarabad,hajderabad,hyderabad ap,khajdarabad,khajderabad,hai de la ba,haidarabada,haidarabadu,haiderabado,haitarapat,hayadrabada,hydr abad,hydr abad dkn,hydrabad
    Rio de Janeiro;BR;;America/Sao_Paulo;ciutat de rio de janeiro,rio,rio d janeiro,rio de janeiru,rio de janero,rio de janeyro,rio de zaneiras,rio de zaneiros,rio de zaneyro,rio de zhaneiro,rio de zhanejro,rio nte tzaneiro,rio-de-janejro,rio-de-janeyro,rio-de-zaneiro,rio-de-zanejro,rio-de-zaneyro,rio-de-zhanejro,rio-de-janeiro,riodezaneiro,riu de janeiro,riu de janeiru,riviethe de janvyi,rya-deh-zhanehjra,sao sebastiao do rio de janeiro,urbs fluminensis,iriyo ti ceniro,li yue re nei lu,liudejaneilu,rath ri xode ca ne ro,ri xode ca ne ro,rio-de-zhaneiro,riodejaneiro,riyea di janirea,riyo di janairo,riyo di janero,riyo di jeneriyo,riyo di jenero,riyo di jyaneriyo,ryw dh znyyrw,ryw dw zhanyrw,ryw dwzhanyrw,ryw dy janyrw
    Suzhou;CN;;Asia/Shanghai;szv,so-chiu-chhi,soochow,soutsoou,su-chou,su-chu-su,su-ciu,su-cou,suchjou,suchzhou,sudzhou,sudzou,sugouo,sutsjou,suzhou shi,suzhou i jiangsu,szucsou,to chau,wu-hsien,cuco,ssujeou si,su cow,su zhou,su zhou shi,suzu,swjw,swzhw,swzhww
    Puxi;CN;;Asia/Shanghai;pusi,pu xi
    Zhengzhou;CN;;Asia/Shanghai;cgo,cencou,ceng-cou,cengcou,cheng,cheng-chou,cheng-chou-shih,cheng-hsien,chengchow,chhiang-chu-su,chzhehnchzhou,chzhenchzhou,cjencjou,csengcsou,cwngcouh,czengczou,dang-ciu,dzendzou,dzengdzou,dzengdzov,dzhundzhou,genggouo,trinh chau,tsentsoou,zengzou,zhengtsjou,zhengzhou shi,canaco,cancau,ceing cow,cencavu,iphone city,jeongjeou si,tshnghtshw,zheng zhou,zheng zhou shi,zhngzhw,zhyngzhw
    Ahmedabad;IN;;Asia/Kolkata;amd,achmentampant,ahmadabad,ahmadabadas,ahmadabado,ahmadobod,akhmadabad,akhmadabad shaary,akhmedabad,amadavad,amdavada,amedabato,amedebatum,exmetabad,a mei da ba de,a wa,afumadabado,ahamadabad,ahamadabada,ahamedabada,ahimadabada,ahmadabadi,ahmd abad,ahmdabad,ahmdabad - hyndystan,ai ha mai da ba de,ai ha mai de bao,akamatapat,amadabada,amadabadeu,amadaraada,amadavada,xah mda bad,ya mei da ba de
    Abidjan;CI;;Africa/Abidjan;abj,abican,abidzan,abidzana,abidzanas,abidzans,abidzhan,abidzhan shaary,abigano,abijan,abiyan,abizhan khot,ampitzan,a bi rang,a bi ren,abdjan,abidajana,abijana,abijang,abijani,abydjan,abyjan,xabi can
    Nanning;CN;;Asia/Shanghai;lam-leng-chhi,nng,nam ninh,nam-nen-su,namzningz,nan-ning,nan-ning-shih,nang-ning,nanin,naning,naningas,naningo,nannin,nannina,nanning shi,nanninq,yung-ning,yung-ning-hsien,hnan hning,nan ning,nan ning shi,nananinga,naniga,nanim,nanning si,nannyng,nanyng,nanyngh
    Kunming;CN;;Asia/Shanghai;con minh,gvwnhmingz,kmg,kchun-ming,khun-beng-chhi,kong-ming,kounmink,kuenming,kunmin,kunmina,kunming shi,kunmingas,kunmingo,kunminq,yun-nan,yunnanfu,kanamiga,khunh ming,kn ming,kun ming,kun ming shi,kunamim,kunaminga,kunming si,kunminga,kwnmng,kwnmyng,kwnmyngh,qwnmyng
    Shijiazhuang;CN;;Asia/Shanghai;chentow,chioh-ka-chng-chhi,sjw,shicziyajuan,shiczjachzhuan,shih-chia-chuang,shih-chia-chuang-shih,shih-chuang-shih,shih-men,shih-men-shih,shihjiazhuang,shihkiachwan,shihkiachwang,shijiazhuang shi,shitszyachzhuan,shizhjazhuan,shudzjadzhuan,siciyajuang,sicsiacsuang,sidziadzuangas,sidzjadzuana,sidzjadzuang,sigjaguango,sioh-ga-cong,sitziazouank,swzgyahcuengh,thach gia trang,chux ceiy cwng,sa-cyacvanga,seujajwang si,shi jia zhuang,shi jia zhuang shi,shidziajuani,shyjyatshwangh,shyjyazhwang,sijiyajhuyam
    Changchun;CN;;Asia/Shanghai;cgq,cancun,cancuna,cangcun,cangcunas,cangcuno,cangzcenh,cchang-cchun,chanchun,changchuen,changchun shi,chhong-chhun-su,csangcsun,diong-chung,hsin-chin,hsin-ching,hsinking,kwan-cheng-tze,tiong-chhun-chhi,truong xuan,tschangtung,cangacuna,chang chwn,changachuna,changchun si,changchwn,jangchun,tshanghtshwn,zhang chun,zhang chun shi
    Pudong;CN;;Asia/Shanghai;pho gjong,pootung,pudun,pu dong,pu dong xin qu,shang hai pu dong
    Sydney;AU;New South Wales;Australia/Sydney;syd,sanctus dionysius,sedniejos,sek-na,sidnef,sidnei,sidnej,sidneja,sidnejo,sidnejus,sidney,sidni,sit-ni,sydneium,sydney city,citni,shidoni,sidani,sideuni,sidniy,sydny,xi ni,xue li
    Singapore;SG;;Asia/Singapore;danmaxi,garden city,little red dot,sin,sin-ka-po,singapore city,singapour,singapur,singapura,sinkapoure,syonan-to,temasek,tumasik,cinkappur,prathes singkhpor,shingaporu,sigapura,sing-gapol,sing-gapoleu,singkh por,sngapwr,snghafwrt,syngpwr,xin jia po,xing jia po
    Melbourne;AU;Victoria;Australia/Melbourne;greater melbourne,mel,melben,melborns,melbourne city,melbournum,melburn,melburna,melburnas,melburno,melpurn,melvourni,mailabarana,mel beirn,melaborna,melbeoleun,melbeon,melporn,meruborun,mlbwrn,mo er ben,mylbrn,xin jin shan
    Dar es Salaam;TZ;;Africa/Dar_es_Salaam;dar,dar es salam,dar as-salom,dar es salamas,dar es salams,dar es-salaam,dar es-salam,dar-ehs-salam,dar-ehs-salam shaary,dar-es-salaam,dar-es-salam,darasalam,daresalama,daresalamo,daressalaam,daressalam,daruesselam,darusselam,ntar es salam,ntontoma,da lei si sa la mu,daleueseusallam,dar alslam,dar-es-salami,dar-xes-salam,dara asa salama,dara esa salama,daralslam,daruesusaramu,san lan gang
    Saint Petersburg;RU;;Europe/Moscow;agia petroupole,betuyrbukh,cankt-peterburg,led,leningrad,leningrado,lenjingrad,lungsod ng sankt-peterburg,peterburg,peterburgo,peterburi,petersburg,petrapilis,petrograd,petrogrado,petrohrad,petropolis,petursborg,pietari,piiteri,piter,spb,saint petersbourg,saint-petersbourg,san petersburgo,san pietroburgo,san pietruburgu,sankt peitersbuerg,sankt peterburg,sankt peterburgas,sankt petersborg,sankt petersburg,sankt peterzburg,sankt-peterburg,sankt-peterburgo,sankt-peterburq,sankt-petersburg,sankti petursborg,sanktpeterburga,sant petersburg,sant petersburgo,sant-petersbourg,santa peterburg,sao petersburgo,sint petersbork,sint-petersburch,sint-petersburg,st petersburg,szentpetervar,leningeuladeu,sangteupeteleubuleukeu,sankutopeteruburuku,sant btrsbrgh,seinteupiteojeubeogeu,sent pi te xrs beirk,senta pitarasabaraga,senta pitarsabarga,sheng bi de bao,sn ptrzbwrg,snqt ptrbwrg
    Taiyuan;CN;;Asia/Shanghai;daiyienz,tyn,tai-nguong,taigiouan,taijuan,taijuana,taiyuan shi,taiyuan-fu,taiyuenum,tajjuean,tajjuen,tajjuan,tajuanas,tajuano,tayyuan,tchaj-juean,tchaj-juan,thai nguyen,thai-goan-chhi,yangku,yanka,tai yuan,tai yuan shi,taiwian si,tay ywan,tayiwani,tayy ywan,tayywan,thi hywn
    Alexandria;EG;;Africa/Cairo;aly,al iskandariyah,alegsandiri,alehandriya,aleixandria,alejandria,aleksandria,aleksandrii,aleksandrij,aleksandrija,aleksandrio,aleksandriya,aleksandrje,aleksandryja,aleksandryjo,alesandria degito,alessandria,alessandria deggittu,alessandria e naggitto,alexandreia,alexandria magna,alexandrie,ałesandria degito,cathair alastair,el iskandariya,iskandariah,iskandariya,iskandariyah,iskandri,iskenderiye,iskindiriya,lisandria degittu,taskendrit,alaksantriya,alaskndryt,alegjandriya,alekajandriya,alekcantiriya,alekjhandriya,allegsandeulia,arekusandoria,askndryh,elekjhandriya,sikandariya,xa lek san de riy,ya li shan da gang,ya li shan zhuo
    Bangkok;TH;;Asia/Bangkok;amphoe phra nakhon,bkk,bancac,bancocum,bancoque,banghok,bangkok metropolis,bangkoka,banguecoque,bankok,bankokas,bankoko,banqkok,changwat phra nakhon,krung thep,krung thep maha nakhon,krung thep maha nakhon amon rattanakosin mahintarayutthaya maha dilok phop noppharat ratchathani buri rom udom ratchaniwet maha sathan amon phiman awatan sathit sakka thattiya witsanukam prasit,krungdeb,man-kuk,phra nakhon,siayuthia,the city of angels,bainkaka,bainkoka,bamkoka,bangkog,bangkwk,bankeakk,bankoku,bankwk,bngqwq,bnkak,byankak,byankaka,camraata byankaka,krungtheph,krungthephmhankhr,man gu,penkak
    Kano;NG;;Africa/Lagos;byen kano,cano,kan,kanas,ka nuo,kanw,kanw  nyjryh,qnw
    Santiago;CL;;America/Santiago;ciles santjagas,ciudadsantiago,scl,sanctiacobi,santiago de chile,santiago de xile,santiago del cile,santiago do chile,santiago du chili,santianko,santjago,santjago de chile,santjago de chili,santixako,santiyago,santyaghw,santyagw,santyyagw,sheng de ya ge
    Cape Town;ZA;;Africa/Johannesburg;altepetl in cabo,ar chab,cpt,cape toun,cidade do cabo,cita del cap,citati du capu,citta del capo,cittae do cavo,ciuda del cabu,ciudad del cabo,ciudat do cabo,ciutat del cap,civitas capitis,el cabo,fokvaros,hoefdaborg,hovdastadur,hofðaborg,høvdastaður,ikapa,kaapstad,kaapsted,kab town,kabe urbe,kaburbo,kaepstad,kapetown,kapkaupunki,kaplinn,kapske mesto,kapske misto,kapstad,kapstaden,kapstadt,kapsztad,keip taoun,keiptaun,keiptauna,keiptaunas,keiptauns,kejptaun,kep taun,keyptaun,keyptawn,le cap,li kap,lo cap,lurmutur hiria,sita del cao,sita del cap,tref y penrhyn,yvy akua tava,hao wang jiao zhen,kai pu dui,kai pu dun,keipeutaun,kep tavun,keputaun,khep thawn,kyb tawn,cittæ do cavo
    Peshawar;PK;;Asia/Karachi;pew,pesabar,pesavar,pesavara,pesavaras,pesavaro,pesaver,peschawar,peshavar,peshovar,pesjawar,peszawar,pexauar,bai sha wa,byshawr,pecavar,pes war,peshawaru,pesyawaleu,pshawr,pyshawr
    Zibo;CN;;Asia/Shanghai;c-po,chang-chou-shih,chang-tien,chang-tien-shih,chu-phok-chhi,cu-bauk,czybo,dzubo,truy bac,tzu-po,zhangdian,jjeubo si,shi bo shi,zaybw,zi bo,zi bo shi,zybw
    Jeddah;SA;;Asia/Riyadh;chidda,cidda,ciddae,cidde,djedda,djeddah,djidda,dschidda,dzeda,dzedda,dzhida,dzhidda,dzhiddae,dzhiddat,dzhidde,dzhyda,dzida,dzidd,dzidda,dzsidda,dzudda,gedda,gidda,gido,iedda,jed,jaddah,jedda,jida,jidda,jiddah,jidde,judah,juddah,tzenta,yida,yidda,zhidda,gdh,jada,jdh,jdt,jeda,jeddaha,ji da,jitta,yid dah
    Chennai;IN;;Asia/Kolkata;cenaj,cenajo,cenajus,cenay,cennai,cennaj,chehnai,chenaj,chennai - cennai,chennaj,csennai,maa,maderaspatanum,madras,tamizhagam,tamulinadu,tsennai,cen ni,chenai,chnay,chnayy,chynay,chynayy,jin nai,qing nai,tshynay
    Kolkata;IN;;Asia/Kolkata;ccu,calcuta,calcutta,caligardamana,kaelkuettae,kalikata,kalkata,kalkota,kalkouta,kalkueta,kalkuta,kalkutta,kolkat,kolkate,kolkato,sealdah,jia er ge da,jia li ji da,kalakata,kalakatta,klkta,klkth,klkwth,ko l ka ta,kolakata,kolkatta,korukata,kwlkata,qwlqth
    Xiamen;CN;;Asia/Shanghai;a-muong,amoy,e-mng-chhi,ha mon,ha-mun-su,hiyamin,hsia-men,hsia-men-shih,hsziamen,shamen,sia-men,siamen,siamenas,sjamen,sjamun,ssu-ming,ssu-ming-hsien,szeming-hsien,xmn,xiamen - sha men,xiamen city,xiamen shi,seiy he min,sha men,sha men shi,shyamn,shyamyn,siamini,syameon si
    Surat;IN;;Asia/Kolkata;stv,suratas,surate,surato,curat,su la te,surata
    Yangzhou;CN;;Asia/Shanghai;chiang-tu,chiang-tu-hsien,duong chau,han-chiang,inciue,iong-chiu-chhi,iong-ciu,janchzhou,jancjou,jandzhou,jang-cou,jangdzou,jangdzov,kiangtu,yty,yang-chou,yang-chou-shih,yang-chow-fu,yangchow,yangjo shehiri,yangtsjou,yang zhou,yang zhou shi,yanghtshw,yangjeou si,yangzhw,inciu
    Huai'an;CN;;Asia/Shanghai;chuaj-an,hia,huai-yin,huai-yin-hsien,huai-yin-shih,huaiyin,hwaiyin,hwaiyin-hsien,khuajan,qingjiang,tsingkiangpo,tsinkiangpu,huai an,huai an shi,hwaiansi
    Guiyang;CN;;Asia/Shanghai;goi-iong,guejang,guejjan,guijang,guijangas,guijango,guiyang shi,gujjan,guyan,guyyan,gveiyangz,kwe,kuei-chu,kuei-yang,kuei-yang-shih,kuej-jang,kui-iong-chhi,kweichu,kweiyang,kweiyangfu,queiyanga,quy duong,quyinq,ghwyyangh,gu-iyang si,gui yang,gui yang shi,gwy yang,gwyyang,kuy hyang
    Yangon;MM;;Asia/Yangon;dagon,jangon,jangon khot,jangona,jangono,jangun,ngiong-kong,rgn,rangon,rangoon,rangoun,rangum,rangun,rangunas,yangjgvangh,yankoun,yanqon,iangoni,iyanguna,raankone,raankonemyahoet,raguna,ranguna,rngwn,yang guang,yang-gon,yanghwn,yangkung,yanguna,yangwn,yanjwn,yankon
    Bao'an;CN;;Asia/Shanghai;
    Kabul;AF;;Asia/Kabul;cabool,caboul,cabul,cabura,caubul,kbl,kabil,kaboel,kabol,kaboul,kabula,kabulas,kabuli,kabulo,kabura,kampoul,kobul,kubha,ka bu er,kabl,kaburu,kabwl,kapul,ke bu er,khabul
    Nairobi;KE;;Africa/Nairobi;nbo,nai-lok-pi,nairoba,nairobia,nairobis,nairoby,nairompi,nairovi,najrobi,najrobi osh,najrobio,najrobo,nayiiroobii,nayrobi,nayroobi,nayropi,nayrubi,lai luo bi,nai luo bi,nailobi,nairopi,nayreabi,nayrwby,nei luo bi,nirobi,nyrwby,nyyrwby
    Wuxi;CN;;Asia/Shanghai;bu-sek-chhi,u-sek,usi,usis,vo tich,vuhszi,vusi,vusio,vuzsiz,wux,wu-hsi,wu-hsi-hsien,wu-hsi-shih,wu-si,wusih,wusih-hsien,wusihsien,wuxi shi,usi si,vukasi,wu xi,wu xi shi,wwshy,wwsy,xu si
    Giza;EG;;Africa/Cairo;al jizah,el gizeh,el-giza,ghizeh,gizah,gize,gizeh,gizo,guiza,spx,aljyzt,jyzh
    Lanzhou;CN;;Asia/Shanghai;kao-lan-hsien,kaolan,lhw,lan chau,lan-chiu-chhi,lan-chou,lan-chou-shih,lan-cou,lanchjou,lanchow,lanchowfu,lancjou,lancsou,landzhou,landzou,landzov,lang-ciu,langouo,lantsjou,lantsoou,lanzcouh,lanzhou shi,hlan cow,lan jw,lan zhou,lan zhou shi,lanazu,lanjeou si,lanjhu,lantshw,lanzhw
    Bamako;ML;;Africa/Bamako;bko,bamaco,bamaco - bamako,bamakas,bamaku,bammaco,bammako,mpamako,ba ma ke,bamakw,bmqw
    Riyadh;SA;;Asia/Riyadh;al-riad,al-riyad,ar riyadh,ar-riaad,ar-rijad,ar-riyad,ar-riyod,ehr-rijad,ehr-ryjad,er-rijad,er-riyad,ruh,riaad,riad,riade,riadi,riado,riadum,riant,rihad,rijad,rijada,rijadas,riyad,alryad,er-riadi,li ya de,liyadeu,raiyadha,riyada,riyadha,riyado,riyat,ryad,ryyad,ər-riyad
    Fuzhou;CN;;Asia/Shanghai;foc,focheum,foochow,foutsoou,fouzhou,fu-chou,fu-chou-shih,fu-cou,fuchau,fucheu,fuchzhou,fucjou,fucsou,fudzhou,fudzou,fugouo,fuk-chu-su,futsjou,fuzcouh,fuzov,hok-chiu-chhi,hok-ciu,lin-sen,lin-sen-hsien,min hsien,min-hou,min-hou-hsien,minhow,minhow-hsien,phuc chau,fu zhou,fu zhou shi,fuco,fw jw,fwjw,fwzhw,phucau,pujeou si
    Ürümqi;CN;;Asia/Urumqi;ueruemqi,dihua,dikhua,oeremce,ouroumtchi,ouroumtsi,ti-hua,ti-hua-hsien,ti-hua-shih,tihwa,tihwafu,tikhua,tikhva,ueruemchi-su,ueruemci,ueruemcsi,ueruemqi-chhi,urc,urumchi,urumchy,urumci,urumcio,urumcis,urumczi,urumi city,urumptsi,urumtschi,urumtsi,urumutsi,urunchi,wulumuqi,arwmchy,awrwmchy,awrwmtshy,di hua,ulumuchi si,urumaci,urumaki,urumucci,urumuchi,urumuchi shi,wu lu mu qi,wu lu mu qi shi,xu rum chi,oremce,urumcsi,urumqi-chhi
    New Taipei City;TW;;Asia/Taipei;nea taipei,neu-taipeh,new taipei,nieuw taipei,nouveau taipei,nova taipe,nova tchaj-pej,novi taipei,novi tajpej,novij tajbej,novyj tajbehj,nowe tajpej,nueva taipei,nuova taipei,xinbei city,yeni taipei,sinbeisi,xin bei,xin bei shi
    New Territories;HK;;Asia/Hong_Kong;new territory hong kong,novye territorii,xinjie,xin jie
    Chattogram;BD;;Asia/Dhaka;cgp,cattagram,cetagons,chitagong,chittagong,chittagong ghat,chottogram,chytagong,citagaon,citagong,citagonga,citagongas,citagongo,cittaqonq,cottogram,csittagong,islamabad,catagamva,catagrama,cattagrama,chittagon,chytagwng,cirragean,cit ta kxng,cittagang,cittagonga,cittakon,ji da gang,ji da gang shi,shytaghwngh,shytajwnj,zytgwng
    Addis Ababa;ET;;Africa/Addis_Ababa;add,addis abaeba,addis abbaba,addis abeba,addis-abeba,addis-abebae,addisaaba,addisz-abeba,adis ababa,adis abeba,adis-abebo,adisabeba,adys-abeba,antis ampempa,atis apapa,finfinne,neanthopolis,tungga,a di si a bei ba,addisa ababa,adis-abeba,adisa ababa,adiseuababa,adisuabeba,adys ababa
    Zaozhuang;CN;;Asia/Shanghai;cao-cuang,cho-chng-chhi,co-cong,czaochzhuan,i-hsien,tao trang,tsao-chuang,tsao-chuang-shih,tsaochwang,tssaochwang,jjaojwang si,zao zhuang,zao zhuang shi,zawzhwang
    Zhongshan;CN;;Asia/Shanghai;chung-san-su,cung-san,dzungshan,hhs,jongshen shehiri,trung son,xiangshan,zhongshan shi,zongsan,jungsan si,zhong shan,zhong shan shi
    Shantou;CN;;Asia/Shanghai;chaoshan,ciu san,laiwu,swa,san gjau,san tau,san-tchou,san-theu-su,sang-tau,santau,santou,santouo,santov,shantow,sjantou,swatow,chao shan,santeou si,saw thea,shan tou,shan tou shi,shantw,shantww
    Los Angeles;US;California;America/Los_Angeles;angelopolis,ciudad de los angelos,cuidad de los angelos,el pueblo de nuestra senora la reina de los angeles de porcivncula,el pueblo de nuestra senora de los angeles de porciuncula,el pueblo del rio de nuestra senora,lax,la reina de los angeles de porciuncula,lok-chham-ki,los andzelas,los andzeles,los andzheles,los andzhelis,los anjeles,los antzeles,los anxheles,los anxhelos,los anzeles,los anzheles,los-anceles,los-andzeles,los-andzhehles,los-andzheles,los-angeleso,los-anjeles,los-anzheles,los-anzheles shaary,losandzelosa,lungsod ng los angeles,luos andzels,os anxeles,pueblo de los angeles,pueblo los angelos,el-ei,las aynjls,las encalas,las enjales,las enjalis,lasa ainjalasa,lasa enjalasa,lasa enjilasa,leas anceles,los-anjelesi,losa enjelasa,losa enjelisa,losa enjelsa,loseuaenjelleseu,loseuenjelleseu,ls anjls,luo shan ji,lws anjls,lws anjlws,lws anjlys,lxs xæ n ce lis,rosanzerusu
    Faisalabad;PK;;Asia/Karachi;faisalabada,faisalabado,fajsalabad,feisalabadas,fejsalabad,lyp,lyallpur,shah faisalabad,faisarabado,fysl abad
    Dubai;AE;;Asia/Dubai;dxb,dabei,dibai,dibay,doubayi,dubae,dubai city,dubai emiraat,dubaija,dubaj,dubajo,dubajus,dubay,dubayy,dubæ,fort dabei,ntoumpai,dby,dbyy,di bai,dobai,du bai,dube,dubi,dwbyy,tupai
    Yokohama;JP;;Asia/Tokyo;iokogama,jakagama,jokohama,jokohamo,jokokhama,yok,yokohama-shi,yokohamashi,heng bang,heng bang shi,heng bin shi,yoa koa ha ma,yokohama si,ywkwhama,ywqwhmh
    Ningbo;CN;;Asia/Shanghai;chiang-pei-an,leng-pho-chhi,ngb,nen-po-su,ninbo,ning-hsien,ning-po,ning-po-shih,ningbo shi,ningpo,ninh ba,yin-hsien,hning paw,nangbw,ning bo,ning bo shi,ningbo si,nngbw,nynghbw
    Nanhai;CN;;Asia/Shanghai;nan hai
    Casablanca;MA;;Africa/Casablanca;ad dar al bayda,anafi,anfa,cmn,casa branca,casabranca,dar-el-beida,dar-uel-beyda,darul baidha,dar-ul-beyda,ed dar el baida,kasablank,kasablanka,kasablankae,kazablanka,kazablanko,tigemmi tamellalt,white house,daralbyda,ka sa bu lan ka,ka sab l xng ka,kacapilanka,kasabalanka,kasabeullangka,kasabilanika,kasaburanka,qzblnqh
    Ibadan;NG;;Africa/Lagos;iba,ibadan shaary,ibadana,ibadanas,ibadano,impantan,abadan,aybadan,yi ba dan
    Puyang;CN;;Asia/Shanghai;pujan,pujiang,pukiang,pukianghsien,puyang jiedao,pu yang,pu yang jie dao
    Ankara;TR;;Europe/Istanbul;ank,anakara,ancara,ancyra,ang-ka-la,angara,angkara,angora,anguriyah,ankar,ankara khot,ankaro,ankiwria,ankuara,ankura,ankyra,anqara,enguri,enkiwriw,enqere,akara,an ka la,angkala,anqrh,anqrt,xangkara
    Shiyan;CN;;Asia/Shanghai;chap-ian-chhi,s-jen,sek-ieng,shih-yen,shih-yen-chen,shih-yen-shih,shijen,shiyan shi,shujen,thap yen,wds,seuyen si,shi yan,shi yan shi,shyyan
    Hohhot;CN;;Asia/Shanghai;choech chot,choch chot,het,hohhot shi,hohhot-chhi,hohhot-su,hohotas,hohoto,hou-ho,hoxhot,huhe hoter,huhehaote,huhehot,huhhot,khokh khot,khokhot,khukh-khoto,koekxot shehiri,kuei-hua,kuei-sui,kuei-sui-hsien,kuei-sui-shih,kuku-khoto,kwei-hwa-cheng,kwei-hwa-ting,kweihwa,kweihwa-suiyuan,kweisui,kweisui-hsien,kokxot shehiri,suiyuan,fufuhoto,fufuhoto shi,hohahata,hohhota,hohihoti,hohota,hu he hao te,hu he hao te shi,hu hxt,hu shi,huheohaoteo si,hwhhwt,hwhwt
    Berlin;DE;;Europe/Berlin;ber,beirlin,belin,berleno,berlien,berliin,berliini,berlijn,berlim,berline,berlini,berlino,berlyn,berlynas,berolino,berolinum,birlinu,estat de berlin,perlin,bai lin,barlina,beleullin,berurin,bexrlin,brlyn
    Tangshan;CN;;Asia/Shanghai;gjuong son,tvs,tangsan,tangsanas,tangsano,tanshan,tchang-san,tongshan,tang shan,tang shan shi,tangasana,tangsan si,tangsana
    Rawalpindi;PK;;Asia/Karachi;rwp,ralalpindi,ravalpindi,ravalpindis,ravalpindo,ravalpindzi,ravalpinti,iravalpinti,la wa er pin di,lawalpindi,ravalapidi,ravalapindi,ravalpyndy,rawa lpin di,rawarupindi,rawlbndy,rawlpndy
    Lüliang;CN;;Asia/Shanghai;lueliang,ljujljan,lu liang shi
    Durban;ZA;;Africa/Johannesburg;dur,durbana,durbanas,durbano,durbanum,ethekwini,itheku,ntermpan,port natal,thekong,daban,darabana,darban,darbana,de ban,de xr ban,deoban,die bin,drbn,durbani,dwrban,dyrban,tarpan
    Anshan;CN;;Asia/Shanghai;aog,an son,an-san,an-san-chhi,an-shan-shih,ang-sang,ansanas,ansano,anshan shi,ansjan,anxan,an shan,an shan shi,anasana,ansan si
    Changzhou;CN;;Asia/Shanghai;czx,cangdzou,cangdzov,canggouo,cchang-cou,chanchzhou,chandzhou,chang-chow-fu,changchow,changdzou,changtsjou,chanzhou khot,csangcsou,siong-chiu-chhi,siong-ciu,thuong chau,wu-chin,wu-chin-hsien,wujin,wutsin,chang zhou,chang zhou shi,changjeou si,changzhw
    Busan;KR;;Asia/Seoul;bousan,busan-si,fousan,fusan,fuzan,pus,phu san,pusan,pusana,pusano,tsau-liang-hai,busana,busangwang-yeogsi,busani,busansi,bwsan,fu shan,fu shan guang yu shi,fu shan shi,pu san
    Madrid;ES;;Europe/Madrid;la villa y corte de madrid,los madriles,lungsod ng madrid,mad,ma-daik-li,ma-tet-li,madrid osh,madridas,madride,madridi,madrido,madrids,madril,madrit,madrite,madryd,madryt,magerit,maidrid,mairil,makelika,matrit,matritum,ma de li,madarida,madeulideu,madorido,madorido shi,madri,madrida,mdryd,myadrida,mydrd
    Pyongyang;KP;;Asia/Pyongyang;binh nhuong,fnj,heijo,heijo-fu,heizyo,heizyo hu,hpyeng-yang,p-hjong-jang,pchenjanas,pchjongjang,phenian,phenjan,phenjana,phyeng-yang,phyong-yang,pienyang,pingyang,piongiang,pionguiangue,pionyang,pjoengjang,pjongian,pjongjang,pjongjango,pkhenjan,pxenyan,pyeongyang,pyoengyang,pyongyang-si,bywnghyangh,peiyngyang,ping rang,ping rang shi,piyam iyam,piyonyan,pkheniani,pyamgayanga,pyang yang,pyeong-yang,pyeong-yangjighalsi,pyeong-yangsi,pyongayanga,pywng yang,pywngyang
    Pune;IN;;Asia/Kolkata;pnq,poona,poune,pun,puna,punae,puneo,puni,puno,bwnh,pu na,pune sahara,pwna,pwnh,pwny
    Datong;CN;;Asia/Shanghai;dat,dagu,daido,datong city,datongas,datongo,datun,datung,gjai gjong,ta-jen,ta-jen-hsien,ta-ku,ta-tchung,da tong shi,datung si,datwng
    Bursa;TR;;Europe/Istanbul;boursa,brossa,broussa,brousse,brusa,brussa,burs,bursae,burso,prousa,prusa,prusa ad olympum,yei,bu er sa,buleusa,bur sa,burasa,burisa,burusa,bwrsa,bwrsh,bwrst
    Changsha;CN;;Asia/Shanghai;csx,cangsa,cangzsah,cansa,cchang-sa,changsha city,changsja,chansha,chhong-sa-su,csangsa,diong-sa,tng-soa-chhi,truong sa,cangasa,chang cha,chang sha,changsa,changsa si,channasa,tshanghsha,zhang sha,zhang sha shi
    Quezon City;PH;;Asia/Manila;ciudad quezon,keson-siti,kezon siti,kezonurbo,lungsod quezon,quezon,quezon-stadt,kui song shi
    Jaipur;IN;;Asia/Kolkata;caypur,dzaipur,dzaipuras,dzajpur,dzajpura,dzhajpur,dzsaipur,gajpuro,iaipura,jai,jainagar,jaipur city,jayapur,jaypur,jeypore,tzaipour,zhajpur,ceyppur,chay pu ra,jaipuleu,jaipura,jaipuru,jayapura,jayapuram,jaybwr,jaypwr,jypwr,zhai pu er,zhai pu ya
    Huainan;CN;;Asia/Shanghai;huai nan shi
    Surabaya;ID;;Asia/Jakarta;kota surabaya,kutha surabaya,sub,soerabaja,soerabaya,sourabaya,sourampagia,surabaia,surabaja,surabajo,si shui,sulabaya,sura ba ya,swrabaya,swrbyh
    Incheon;KR;;Asia/Seoul;chemulpo,incchon,incheon-si,inchkhon,inchkhun,inchon,inchona,incon,inconas,incono,incshon,incxon,intson,jcn,nhan xuyen,anchn,anchywn,antshwn,aynchywn,inacom,incevona,incheongwang-yeogsi,incheonsi,inciyona,inkiyon,ren chuan guang yu shi,xin chxn
    Haikou;CN;;Asia/Shanghai;chaj-kchou,hak,hai khau,hai-kau,hai-khau-chhi,haijgouj,haik-how,haikou shi,haikow,hajkou,hajkouo,haykou,heihow,hoi hao,hoihau,hoihow,khajkou,xeyko shehir,hai kou,hai kou shi,haikeou si,hayikwe,haykw
    Caracas;VE;;America/Caracas;ccs,caracae,caraques,karakas,karakasa,karakasas,karakaso,santiago de leon de caracas,ka la ka si,ka raka s,kalakaseu,karakasu,karakkas,kraks
    Kyiv;UA;;Europe/Kyiv;caenugeard,chijv,chiovia,civ,cænugeard,iev,kaenugardur,keju,ki ep,kiebo,kief,kieu,kiev,kiev osh,kievi,kievom,kievu,kiew,kiiev,kiiv,kijev,kijeva,kijevas,kijew,kijiv,kijivo,kijo,kijow,kijuw,kijv,kiova,kiovia,kiyev,kiyiw,kjiv,kueyiv,kyev,kyiiv,kyiw,kyjev,kyjiv,kyjiw,kænugarður,kuyiv,ji fu,kheiyf,kiu,kiv,kiva,kiyebha,kiyepeu,kyf,kyiva,kyyf,qyyb
    İzmir;TR;;Europe/Istanbul;azmir,esmirna,izm,ismir,izmira,izmiras,izmiro,smirna,smirne,smyrna,smyrne,yazmir,zmiwrnia,azmyr,ijamira,izamira,izmiri,izumiru,yi zi mi er
    Huizhou;CN;;Asia/Shanghai;chuej-cou,fi-chu-su,huz,hie-ciu,hue chau,hui-chiu-chhi,hui-chou,hui-chou-chen,hui-yang,huichou-fu,huitsjou,hujdzov,khojchzhou,khuehjchzhou,khuejchzhou,khuejdzou,kuei-shan,waichow,waichowfu,waiyeung,weichow,xuyjo shehiri,hu-ijeou si,hui zhou,hui zhou shi,hwyzhw
    Buenos Aires;AR;;America/Argentina/Buenos_Aires;bue,baires,bonaero,bonaeropolis,bos aires,bouenos aires,bouonezar,buehnas-ajrehs,buehnos ajres,buehnos-ajres,buehnos-ajres osh,buenos ajres,buenos ares,buenos ayres,buenos-aires,buenos-ajres,buenos-ayres,buenosairesa,bwenoze,ciudad autonoma de buenos aires,ciudad de la santisima trinidad y puerto de santa maria del buen ayre,lungsod ng buenos aires,santa maria del buen ayre,bawnosxires,bu yi nuo si ai li si,buenos-airesi,buenosaires,buenoseuaileseu,buenosuairesu,bwyns ayrs,bwynws ayrs,bwynws ayrys,byunas airis,byunas ayels,bywns ayrs,puvenas airis
    Yinchuan;CN;;Asia/Shanghai;gin-chhoan-chhi,ho-lan,inc,inchuan,incuanas,jin-cchuan,jinchuan,jincuan,ngan xuyen,ngung-chiong,ning-hsia,ningsia,ningsia-hsien,ningsiafu,thanh pho ngan xuyen,yinchuan shi,yinzconh,inacuyana,inchwan si,mdynt ynshwan,yin chuan,yin chuan shi,yinicuwani,yn chwan,ynchwan,yynchwan
    Taichung;TW;;Asia/Taipei;gjai trung,kota taichung,rmq,tai-tiong-chhi,taicungas,taizhong,taizhong shi,tajchzhun,tajcungo,tajzhun,taychun,tchaj-cung,teyjong shehiri,thoi-chung-su,tai zhong,tai zhong shi,taijung si,tay shangh,đai trung
    Kanpur;IN;;Asia/Kolkata;cawnpore,cawnporne,knu,kanpour,kanpuras,kanpuro,kanpwr,kanapura,kanpuru
    Toronto;CA;Ontario;America/Toronto;taronta,torontas,torontu,torontum,yto,yyz,duo lun duo,roranro,taronto,teareantea,tho rxn to,tolonto,toramto,toranto,toronito,twrntw,twrwntw
    Quito;EC;;America/Guayaquil;kita,kitas,kito,kitu,kuito,quitu,quitum,san francisco de quito,uio,ji duo,ki to,kitto,kvirrea,kvito,kwytw,kytw,qytw
    Brisbane;AU;Queensland;Australia/Brisbane;bne,bresbens,brisbane city,brisbano,brisbehn,brisben,brisbena,brisbenas,brisbin,brismpein,brizbejn,brysben,pu-li-su-pan,beulijeubeon,brisabena,brizabana,brizbeni,brsban,brsbyn,brysban,bryzbn,bryzbyn,bryzbyyn,bu li si ban,bu li si ben,burisuben,pirispen
    Luanda;AO;;Africa/Luanda;lad,loanda,louanda,louanta,luand,luandae,luando,lwanda,saint paul de loanda,sao paolo de loanda,sao paulo da assuncao de luanda,sao paulo de loanda,sao paulo de luanda,st paul de loanda,lu an da,luo an da,luvanta,luxanda,luyanda,ruanda
    Baotou;CN;;Asia/Shanghai;bav,baatou,bao gjau,baotou shaary,bau-tau,bautouo,bugat khot,pao-tchou,pao-tow,paotou,pau-thau-chhi,pau-theu-su,bao tou,bao tou shi,baoteou si,baywtw
    Osaka;JP;;Asia/Tokyo;osa,osaacke,osaca,osaca - da ban shi,osaka-shi,osako,oszaka,awsaka,awzaka,da ban,da ban shi,oosakashi,osaka si,xo sa ka,ywsaka
    Linyi;CN;;Asia/Shanghai;i-chou,ichow,ichowfu,lyi,lam nghi,lan-shan,lim-ki-chhi,lin-i,lin-i-hsien,lin-i-shih,ling-gi,linji,liuyihsien,yichow,lin yi,lin yi shi,lin-i si,lnyy,lynyay
    Baoding;CN;;Asia/Shanghai;bvn,bao gjinh,baodin,baodina,baodingas,bawding shehiri,bo-deng,ching-yuang,pao-ting,pao-ting-shih,po-teng-chhi,prefettura di baoding,tsingyuan,tsingyuan-hsien,bao ding,bao ding shi,baoding si,baywdyng,pea ting
    Kaohsiung;TW;;Asia/Taipei;cao hung,gaosjun,gaosyongshih,gaoxiong,gaoxiongshi,khh,kao-hsiung,kao-hsiung-shih,kaohsiung city,kaoshang,kaosjun,takao,gao xiong,gao xiong fu,gao xiong shi,gaosyung si,kawhsywngh,kaywhsywng,takaoshi
    Brooklyn;US;New York;America/New_York;bklyn,borough of brooklyn,breuckelen,breukelen,broklino,brucclinu,bruklin,bruklina,bruklinas,comitatus bruclinum,kings county,marechkawick,beulukeullin,bru klin,brukalina,brwklyn,brwqlyn,bu lu ke lin qu,burukkurin qu
    Guayaquil;EC;;America/Guayaquil;gye,gouagiakil,guaiaquil,guaiaquilum,guajakil,gvajakil,gvajakila,gvajakilis,gvajakilo,santiago de guayaquil,wayakil,ghwayakyl,gua ya ji er,guayakiru,gvayakila,gwayakil,gwayakl,gwayakwyl,gwayakywl,kwa yaki l
    Belo Horizonte;BR;;America/Sao_Paulo;bhz,bel-horizonto,bello horizonte,belo hte,belo khorizonte,belo orizonte,belo orizonti,belu orizonti,belu-aryzonty,belu-orizonti,bhte,cidade de minas,urbs pulchri horizontis,bailo orizonti,bei luo ao li cang te,belluolijonchi,belo horijhonte,belo horijonte,belo horizonite,belo xo ri sxn chi,beroorizonchi,beroorizonte,blw hwryzwnth,bylw afq,bylw hwryzwnty,pelo aricanc
    Minhang;CN;;Asia/Shanghai;min-hang-chen,ming-hang,minkhan,shang-hai,min xing
    Bazhong;CN;;Asia/Shanghai;bzx,bachzhun,ba zhong,ba zhong shi,bajungsi,batshwngh,bazhang
    Salvador;BR;;America/Bahia;bahia,baia,cidade do sao salvador da bahia de todos os santos,ssa,salvador da bahia,salvador de bahia,salvador de bahio,salvadora,salvadoras,salvadoro,sao salvador,soteropolis,sa er wa duo,sal wad xr,salabhadora,salavadora,salfadwr,salfadwr  bahya,salvadori,salvedora,salwadwr,sarubadoru,saruvuadoru,saubadoleu,slbdwr,slwadwr
    Abuja;NG;;Africa/Lagos;abv,abodza,abouja,abuca,abudz,abudza,abudzha,abugia,abugo,abuya,abuzha,ampouza,a bu gu,a bu jia,abwja,apuja,xabu ca
    Gazipur;BD;;Asia/Dhaka;jaydebpur,joydebpur,joydeypur,gajipura,gajipuru,gazipura,ghazy pwr,ghazybwr
    Chicago;US;Illinois;America/Chicago;chi,cekaga,chi-ka-ko,chicagu,chikago,chykaga,cikaga,cikago,cikaqo,e-chicago,kikako,shikago,sicagum,sikago,the windy city,tsikago,windy city,chikhako,cikako,shkagw,shykaghw,shykagw,shykajw,shyqgw,sikkagea,syqgw,zhi jia ge
    Wenzhou;CN;;Asia/Shanghai;on chau,un-chiu-chhi,ung-ciu,uundzhou,vencsou,vendzou,vengou,vun-chu-su,wnz,wen-chou,wen-chou-shih,wen-cou,wenchow,wenchow-fu,wenju shehiri,wentsjou,wenzhou shi,whenzou,yongjia,yung-chia,yung-chia-hsien,yungkai,yungkia,yungkia-hsien,wen zhou,wen zhou shi,wntshw,wnzhw,wonjeou si
    Bekasi;ID;;Asia/Jakarta;bekasis,bekaso,kota bekasi,kutha bekasi,beukasi,bkasy,bukashi,bykasy,wu jia si
    Dakar;SN;;Africa/Dakar;dkr,dacar,dakaa,dakara,dakaras,dakaro,ndakaaru,ntakar,da ka er,dakaleu,dakaru,dqr,takkar
    Haiphong;VN;;Asia/Bangkok;hph,hai phong,hajfong,hajfongo,hayfon,khajfon,hai fang shi,haifon,hayfwng,hayfwngh,hayfwnj,hi fxng
    Yunfu;CN;;Asia/Shanghai;hun-phu-chhi,hung-pu,juen-fu,jun-fu,tung-an,van phu,wanfow,yun-fou,yun-fou-hsien,winpu si,yanfw,ynfw,yun fu,yun fu shi,ywnfw
    Navi Mumbai;IN;;Asia/Kolkata;navi moembaai,navi mumbaj,navi-mumbaj,new bombay,nova bombaim,novmumbajo,bmbyy nw,nabimumbai,nabimunbai,navi mumbayi,navi mumpai,nawy mwmbay,nwy mmbyy,xin meng mai
    Mogadishu;SO;;Africa/Mogadishu;mgq,magadiscio,magadysha,maqdishu,mogaadisiyo,mogadiisho,mogadis,mogadisas,mogadischu,mogadiscio,mogadisciu,mogadiscium,mogadish,mogadisho,mogadisjoe,mogadisju,mogadiso,mogadiss,mogadisu,mogadisxo,mogadiszu,mogadixo,mogadixu,mogaidisiu,mogandisio,monkantisou,moqadiso,moukdicho,moukntiso,mugadiccu,mugadishu,mugadiss,muqdisho,muqdishow,muqdishu,xamar,makadisu,meagadisu,mo jia di sha,mo jia di shu,mo jia di xiu,mo kadi chu,mogadisyu,mogarisu,mokaticu,mqdyshw,mqdyshyw,mu gu dou shu,mwgadyshw,mwgdysw,mwghadyshw,mwngadyshw,mwqadyshw
    Kumasi;GH;;Africa/Accra;coomassie,kms,kumase,kumasi shaary,kumasis,kumaso,kumassi,kumasy,ku ma xi,kumashi,kwmasy
    Bandung;ID;;Asia/Jakarta;bdo,bandoeng,banduna,bandungas,bandungo,bandunq,kota bandung,kuta bandung,kutha bandhung,ban dung,bandon,bandungi,bandwng,bandwnj,bndwng,pantun,wan long
    Gujranwala;PK;;Asia/Karachi;gajranvala,gudzhranvala,gudzranvala,gudzranwala,gujranvala,qucranvala,gu jie lan wa la,gujaranvala
    Medan;ID;;Asia/Jakarta;kota medan,kuta medan,kutha medan,mes,medana,medanas,medano,mentan,mdan,me dan,metan,mian lan,mydan
    Lucknow;IN;;Asia/Kolkata;lko,lakhnau,lakkhnau,lakkhnau shaary,laknaou,laknau,laknauo,laknava,lucknow city,luknow,ilakno,lakh nea,lakhanau,lakno,laksnau,lei ke nao,leokeunau,lkhnw,lknaw,rakunau
    Xining;CN;;Asia/Shanghai;hsi-ning,hsi-ning-shih,hszining,sa-ning,se-leng-chhi,shinin,shining shehiri,si-nen-su,si-ning,sihningz,siniin,sinin,sining,sining-hsien,siningas,siningfu,sinino,tay ninh,xnn,xining shi,jinim,shynyng,shynyngh,siniga,sining si,sininga,sinini,synyng,xi ning,xi ning shi,znng
    Ouagadougou;BF;;Africa/Ouagadougou;huagadugu,oua,ouagadouga,ouankantounkou,ougadougou,owagadugu,uagadougou,uagadugu,uagaduguo,uaqaduqu,vagadugu,waaduu,wagadugu,awagadwgw,vakatuku,wa jia du gu,wa ka du ku,wagadougu,wagadwgw,wagadwwgww,waghadwghw
    Nagpur;IN;;Asia/Kolkata;ajni,nag,nagpore,nagpura,nagpuras,nagpuro,nankpour,na ge pu er,nagapur,nagapura,nagapuram,nageupuleu,naghbwr,nagpwr,nagupuru,nakpur
    Fortaleza;BR;;America/Fortaleza;ceara,for,fartaleza,fortalaetia,fortaleza nova de braganca,fortaleza de nova braganca,fortalezae,fortalezo,f xr tale sa,forutareza,fu ta lei sa,fwrtalyza,fwrtalza,phartalija,phorataleza,phortaleja,phortalejha,poleutalleja,pwrtlzh
    Cali;CO;;America/Bogota;clo,calium,kali,kalio,kalis,santiago de cali,ka li,kalli,kaly
    Perth;AU;Western Australia;Australia/Perth;per,peairt,pert,perta,pertas,perth city,perthia,perto,perþ,pet,pirth,purt,byrth,paratha,part,partha,pasu,peoseu,pheirth,po si,prt
    Daegu;KR;;Asia/Seoul;daegu kong-hek-chhi,daegu-si,daikyu,gjai khau,ntenkou,tae,taegu,taikando,taiku,taikyu,tegu,teguo,tehgu,tagu,da qiu guang yu shi,daegugwang-yeogsi,daegusi,daigu,dayigu,dayjw,degu,dyghw,tgw
    Algiers;DZ;;Africa/Algiers;alg,al jazair,al-jezair,alcher,alge,algeirsborg,alger,algeri,algero,algier,algir,alje,aljer,aljir,alse,alxer,alzer,alzhir,alzhir khot,alzhir shaary,alzhyr,alziir,alzir,alzira,alzirs,alzyras,argel,argier,arhel,arjel,arxel,caesair,cathair na hailgeire,cezayir,casair,icosium,jazoir,zzayer,a er ji er,alajiyarsa,aljiyars,aljiyarsa,aljyrz,aljzayr,aljzyrh,alzhiri,aruje,mdynt aljzayr,yaljyr
    Nanchang;CN;;Asia/Shanghai;khn,lam-chhiong-chhi,nam xuong,nam-chhong-su,nan-cchang,nancan,nancana,nancang,nancangas,nancano,nanchan,nanchang-fu,nancianga,nancsang,nang-chiong,nanzcangh,nan chang,nan chang shi,nanacanga,nanacham,nanachanna,nanchang si,nantshangh,nnchang
    Baku;AZ;;Asia/Baku;bak,bacu,bagu,baki,bako,bakoe,bakou,bakue,bakuo,bakuu,baky,bakı,baqu,boku,mpakou,ba ku,bakku,bakw,bakww,pakku
    Nagoya;JP;;Asia/Tokyo;ngo,nagoia,nagoja,nagojo,nagoya city,nagoya-shi,naqoya,ming gu wu,ming gu wu shi,na ngoa ya,naghwya,nagoya si,nagoyashi,nagwya  aychy,ngwyh
    Rome;IT;;Europe/Rome;an roimh,erroma,hrom,lungsod ng roma,mji wa roma,rom,ramma,rhufain,rim,roeme,roma,romma,romo,rooma,roum,rym,rzym,urbs,loma,luo ma,luo ma shi,romi,rwm,rwma
    Queens;US;New York;America/New_York;borough of queens,comte de queens,condado de queens,kuins,kvino,queens county
    Houston;US;Texas;America/Chicago;chiouston,hou,hiu-su-tun,hiustonas,hjuston,hjustona,houston city,hustonia,hustono,hyuston,khjustn,khjustan,khjuston,hiws tan,hiyustan,hou si dun,husatana,hyuseuteon,hyustan,hyustana,hyusuton,hywstn,hywstwn,xiu si dun,ywstwn
    Mashhad;IR;;Asia/Tehran;alexandria,mhd,masant,masat,maschhad,mashad,mashado,mashkhad,masyhad,maxhad,meixad,meshed,mesheda,meshedas,meshkhed,meszhed,mexed,sanaabad,ma shen ha de,mach had,macukat,masahada,mashuhado,masyuhadeu,meshhedi,mshd,mshhd,snabad
    Shaoxing;CN;;Asia/Shanghai;rnx,sao-sing,saosing,shao-hsing,shaohing,shaohingfu,shaosin,shaosing,shaoxing city,shawshin shehiri,siau-heng-chhi,sieu-hing,sjaoxing,thieu hung,saosing si,shao xing,shao xing shi,shawksynj,shawshng,shawshyng,soheung
    Nantong;CN;;Asia/Shanghai;lam-thong-chhi,ntg,nam thong,nan-tchung,nang-tung,nantun,nantung,nentung shehiri,tunchow,tungchow,hna nthng,nan tong,nan tong shi,nantang,nantung si,nantwng
    Baoshan;CN;;Asia/Shanghai;pao-shan,pao-shan-hsien,bao shan
    Kowloon;HK;;Asia/Hong_Kong;chiu-lung,czjulun,kaulunas,koulun,jiu long,julung
    Gaziantep;TR;;Europe/Istanbul;aintab,antep,ayintap,ayıntap,dilok,gzt,gazi-ayintap,gaziantepa,gaziantepas,gaziantepo,gazijantehp,gazijantep,guaziantep,nkaziantep,qazianteb,qaziantep,gajiantepeu,gajiyantepa,gaziantepi,gaziyantepa,gazuiantepu,jia ji an tai pu,ka si xan tep
    Lubumbashi;CD;;Africa/Lubumbashi;elisabethville,elizabethstad,elizabethville,fbm,lubumbashi shaary,lubumbashy,lubumbasi,lubumbasis,lumumbashi,lu ben ba xi,lubumabasi,lubumbasi si,lwbmbashy,lwbwmbashy,rubunbashi
    Manaus;BR;;America/Manaus;barra do rio negro,mao,manaos,manauso,manos,ma nao si,manausu,manaws,mnaws
    Lusaka;ZM;;Africa/Lusaka;lun,lousaka,louzaka,lusaca,lusak,lusako,lu sa ka,lu sha ka,lucakka,lwsaka,lwsqh,lwwsaka,rusaka
    Brasília;BR;;America/Sao_Paulo;bsb,bahsihleihya,brasiliopolis,braxilia,braxiłia,brazileje,brazilia,braziliavaros,brazilija,brazilija shaary,brazilja,braziljo,breselya,mprazilia,ba xi li ya,beulajillia,bra si leiy,brajhiliya,brasiliya,brasylya,brazylya,bresiliya,brzylyh,burajiria,byrazylya,piraciliya
    Zhuhai;CN;;Asia/Shanghai;chau hai,chu hai,chu hoi,chu-hai,chu-hai-chhi,chu-hoi-su,chyu hoy,chzhukhaj,cio-hai,cu-chaj,dzhukhaj,dzukhaj,guhaj,heung chau,hsiang-chou,hsiang-chou-chen,hsiang-chou-fou,huengchow,juxey shehiri,xiangzhou,zuh,zyu hoi,juhai si,jwhay,zhu hai,zhu hai shi,zwhay
    Santo Domingo;DO;;America/Santo_Domingo;ciudad trujillo,sdq,saint domingue,santa-daminga,santo domingo city,santo domingo de guzman,santo-domingo,santo-dominqo,santodoming-go,sheng duo ming ge,sntw dwmyngw
    Lomé;TG;;Africa/Lome;lfw,lameh,lomee,lomeo,luo mei,lwm,lwmh,lwmy,lwmyh,rome
    Multan;PK;;Asia/Karachi;mux,moultan,multanas,multano,mu er tan,multana,murutan
    Havana;CU;;America/Havana;a habana,abana,gavana,gavanae,gavane,hav,habana,hafana,hahvaxnaz,havan,havanna,havano,hawana,khavana,lavan-a,lavana,lavann-a,lhabana,lhavana,la ahuana,la avan,la habana,la havana,la havane,avana,ha wa na,habhana,xia wan na,ħavana,łavana
    Depok;ID;;Asia/Jakarta;dehpak,depok kutha,depokas,kota depok,de bo,de bo shi,depokku,dpwq
    Ordos;CN;;Asia/Shanghai;dsn,erdos,ordos khot,e er duo si shi,eoeoldwosseu si,orudosu shi
    Paris;FR;;Europe/Paris;baariis,bahliz,baris,bariz,lungsod ng paris,lutece,lutetia,lutetia parisorum,par,pa-ri,paarys,palika,paname,pantruche,paraeis,paras,pari,paries,parigge,pariggi,parighji,parigi,pariis,pariisi,pariizu,parij,parijs,parisi,parixe,pariz,parize,parizh,parizh osh,parizo,parizs,parys,paryz,paryzh,paryzius,parais,ville-lumiere,ba li,barys,pairisa,pali,perisa,pryz,pyaris,pyarisa,pyrs
    Coimbatore;IN;;Asia/Kolkata;cjb,koimbator,koimbatore,koimbatur,kojambuttur,kovai,koyambattur,koyamuttur,ge yin bai tuo,koimbatoleu,koyambattura,koyambatturu,koyambatura,koyampattur,koyamputtur,koyanbuttouru,kwymbatwr,kwymbtwr
    Qingyang;CN;;Asia/Shanghai;cinujan,qing yang,qing yang shi
    Port Harcourt;NG;;Africa/Lagos;phc,port harkortas,port harkurt,port kharkurt,port xarcourt,port-kharkort,ugwu ocha,bwrt harkwrt,ha ke te gang,porata harakorata,porta harakorta,poteuhakeoteu,potohakoto,pwrt harkwrt,pwrt hrqwrt
    Pretoria;ZA;;Africa/Johannesburg;e-pitoli,ipitoli,pry,piritoria,pitori,praetoria,prehtoryja,pretooriyaa,pretori,pretoriae,pretorie,pretorii,pretorija,pretorio,pretoriya,pretoriye,pretourii,priturya,pta,tshwane,bi lei tuo li ya,brytwrya,peulitolia,phri thx reiy,pirittoriya,pritoriya,pritteariya,prtwrya,prtwryh,prytwrya,pu li tuo li ya,puretoria
    Córdoba;AR;;America/Argentina/Cordoba;cor,ciudad de cordoba,cordoba i argentina,cordova,corduba,kordava,kordoba,kordobo,kordov,kordova,kordova khot,kordovae,kuorduoba,vila de cordoba,kardoba,kardwba,ke er duo wa,koleudoba,koradoba,korudoba,kweridoba,kwrdwba,kwrdwba  arzhantyn,kxr do ba,qwrdwbh
    Mbuji-Mayi;CD;;Africa/Lubumbashi;bakwanga,boutzi-magi,mjm,mbudzi maji,mbuzhi-mai,mbuzhi-maji,mbuzhy-mai,emabuji-mayi,mbwjy may,mbwjy mayy,mbwjy myy,mu bu ji ma yi,mubujimai
    Aleppo;SY;;Asia/Damascus;alp,alep,alepas,alepo,aleppe,aleppu,berea,beria,beroea,chalepi,halab,halapia,haleb,haleba,halep,heleb,khaleb,khaleb khot,khalepion,madinat halab,veroia,xalab,a lei po,aleppea,allepo,areppo,halaba,hlb,xa lep po
    Kunshan;CN;;Asia/Shanghai;con son,kvn,kan-shan,kchun-san,kunsan,kunsanas,kunshan shi,yushan,yushan zhen,kun shan,kun shan shi,kunsan si,kwnshan,yu shan
    Al Mawşil al Jadīdah;IQ;;Asia/Baghdad;al mavsil al dzhadidakh,almwsl aljdydt
    Zunyi;CN;;Asia/Shanghai;chun-gi-chhi,cong-ngie,cuenji,cun-i,cunji,dzuni,gunji,tsun-i,tsun-i-hsien,tsun-i-shih,tsunyi,tsunyi-hsien,tuan nghia,zyi,zunji,jjun-i si,zun yi,zun yi shi,zwnyay,zwnyy,zwnyyy
    La Paz;BO;;America/La_Paz;a paz,chukiyawu,chuqi yapu,chuqiyapu,ciudad la paz,lpb,la pas,la pasas,la-pas,la-pas shaary,la-pazo,lapasa,nuestra senora de la paz,pax,la ba si,la paja,la pajha,la pasa,labaz,lapaja,lapas,lapaseu,lapaz,rapasu
    Lianyungang;CN;;Asia/Shanghai;lyg,lian yun gang,lian yun gang shi,lyen-wingang si
    Medellín;CO;;America/Bogota;mde,medegin,medelim,medelin,medeljina,medeljinas,medeljino,mai de lin,mdlyn,mdyyn,me de yin,medein,medejin,medelini,medellina,medeyina,meteyin,mydyllyn,mydylyn
    Puning;CN;;Asia/Shanghai;liu-sha-chen,liu-sha-hsu,liusha,opq,pho ninh,punin,pu ning,pu ning shi,puning si,pwnyng
    Indore;IN;;Asia/Kolkata;idr,indaur,indhur,indor,indore madhya pradesh,induras,induro,andwr,ayndwr,idaura,indaura,indoleu,indora,indori,indoru,indura,intor,yin duo er
    Brazzaville;CG;;Africa/Brazzaville;bzv,braza,brazavil,brazavilis,brazavilo,brazzavil,maya-maya,mprazabil,beulajabil,brazafyl,brazawyl,brzwwyl,bu la chai wei er,burazavuiru
    Tashkent;UZ;;Asia/Tashkent;daskent,lithopolis,tas,tachkent,taixkent,taschkent,tashken,tashkend,tashkent osh,tashkenti,tasjkent,taskende,taskent,taskenta,taskentas,taskento,taszkent,taxkent,tochkent,toshkand,toshkent,toshkent shahri,ta shen gan,tasakada,tasakanda,tasakhanda,tashknd,tashqnd,tashukento,taskanda,taskanr,taskantu,tasyukenteu,thach khen t,tshqnd,tsqnt
    Ganzhou;CN;;Asia/Shanghai;cam chau,gandzou,gandzov,gang-ciu,gantsjou,ganzhou shi,kow,kam-chu-su,kan,kan-chou,kan-chou-shih,kan-cou,kan-hsien,kanchow,kong-chiu-chhi,gan zhou,gan zhou shi,ganjeou si,ganzhww,gong zhou,kan zhou,kan zhou shi
    Almaty;KZ;;Asia/Almaty;ala,alma-ata,almaato,almata,almati,almato,almatı,ałmaty,vernyj,vernyy,virnij,werny,a la mu tu,alamati,almaaty,arumatoi,xal mati
    Khartoum;SD;;Africa/Khartoum;al khartum,al khurtum,cartum,chartoum,chartum,chartumas,hartum,hartumo,jartum,krt,kartum,khartoem,khartoun,khartum,khartun,xartum,aaalkhrtwm,haleutum,harutsumu,hrtwm,karttaum,ke tu mu,khartwm,khrtwm
    Hamburg;DE;;Europe/Berlin;amborg,ambourgo,amburgo,amburgu,augusta gambriviorum,gamburg,ham,hamboarch,hamboerg,hamboerj,hamborg,hambourg,hamburch,hamburga,hamburgas,hamburgo,hamburgu,hamburgum,hamburk,hamburq,hambuurich,hamborj,hamepuka,hampuri,hanburgo,khamburg,haimabaraga,haimbarga,ham bur k,hambuleukeu,hamburgi,hambwrg,hambwrgh,han bao,han bao shi,hanburuku,hemburga,hmbwrg,hyambarg,hyambarga,ħamburg
    Sapporo;JP;;Asia/Tokyo;spk,sapara,saporas,saporo,sapporo-chhi,sapporo-shi,sapporoshi,sapporum,szapporo,capporo,sabwrw,sap poa roa,sapwrw,saspolo si,sypwrw,zha huang,zha huang shi
    Songjiang;CN;;Asia/Shanghai;songjiang qu,sunchiang,sunczjan,sung-chiang,sung-chiang-hsien,sungkiang,sungkiang-hsien,sunkiang,sunkiangfu,song jiang,song jiang qu
    Accra;GH;;Africa/Accra;acc,aakra,acra,akara,akkr,akkra,akkrae,akra,akrao,nkran,a ke la,akeula,akura,xak kra
    Curitiba;BR;;America/Sao_Paulo;cwb,corityba,curityba,curytiba,kouritiba,kouritimpa,kuritib,kuritiba,kuritibae,kuritibo,kuritiwa,kuritiyba,kuriytyva,kuryciba,kurytyba,gu li ti ba,ku li qi ba,ku ri ti ba,kulichiba,kurichiba,kuritcibas,kuritipe,kwrytyba,qwrytybh
    Sanaa;YE;;Asia/Aden;sah,sano,sana,sanao,sa na,sanua
    Conakry;GN;;Africa/Conakry;cky,conacri,konakri,konakrio,konakris,konakry,ke na ke li,konakeuli,konakuri
    Tangerang;ID;;Asia/Jakarta;dang ge lang,kota tangerang,kutha tangerang,rto,tangarang,tangerangas,tangerango,tanqeranq,tan ge lang,tang-elang,tangeran,tangrang
    Tijuana;MX;;America/Tijuana;tij,tia juana,tichouana,tichuana,tihuana,tijuano,tikhuana,tikhuanae,tixuana,tykhuana,zaragoza,di hua na,tifuana,tihaw na,tihvana,tikhavana,tykhwana
    Hyderabad;PK;;Asia/Karachi;chainterampant,hdd,haidarabad,haidarabadas,hajdarabad,hajderabad,hajderabado,haydarabad,haydarobod,hiderabad,hyderabad city,hyderabad i pakistan,khajdarabad,khajderabad,aitarapat,hai de la ba,haidarabada,haidarabadi,haidelabadeu,haiderabado,hydr abad,hydrabad
    Beirut;LB;;Asia/Beirut;bey,baeyrut,bairut,bayrut,beiriut,beiroet,beirot,beirots,beirout,beiruta,beirutas,beirute,bejrut,bejruti,bejruto,berut,berytos,berytus,bewout,beyrouth,beyrut,birut,bairuta,bei lu te,beiluteu,beiruti,beiruto,beruta,beyaruta,beyruta,biruta,byrwt,byyrwt,peyrut
    Jieyang;CN;;Asia/Shanghai;chieh-yang,chieh-yang-hsien,chieh-yung,chien yang,czejan,giek-iong,kiat-iong-chhi,kiehyang,kityang,kityang-hsien,rongcheng,swa,tie-jang,yet duong,jie yang,jie yang shi,jieyang si,jy yang,jyyyang
    Jilin;CN;;Asia/Shanghai;cat lam,chi-lin,chi-lin-shih,chi-ling,ciudad de jilin,csilin,dzilin,dzilinas,gek-ling,gilino,girin,girin khot,jil,jilin ceety,jilin city,jilin hiria,jilin shi,jilin i jilin,jilinstad,kiat-lim-chhi,kilin,kirin,kota jilin,ti-lin,yung-chi,yung-chi-hsien,yung-chi-shih,yungki,gylyn,ji lin,ji lin shi,jilin si,jilina
    Jiading;CN;;Asia/Shanghai;chia-tang,chia-ting,chia-ting-hsien,czjadin,jiadingzhen,jiadingzhen jiedao,kiating,kiating ku,jia ding,jia ding zhen,jia ding zhen jie dao
    Bucharest;RO;;Europe/Bucharest;buh,boekarest,boukouresti,bucarest,bucaresta,bucareste,bucuresti,buekres,bukarest,bukaresta,bukarestas,bukareste,bukaresto,bukareszt,bukharehst,bukharest,bukureshh,bukuresht,bukureshta,bukureshti,bukurest,buxarest,bukres,bkharst,bu jia lei si te,bukaresuto,bukulesyuti,bwkharst,bwqrst
    Camayenne;GN;;Africa/Conakry;camayen,kamaenne
    Kakamega;KE;;Africa/Nairobi;ggm,kakamege,ka ka mei jia,kakamga  knya
    Shangqiu;CN;;Asia/Shanghai;kuei-te,kweiteh,shanciu,shangkiu,shangkiuhsien,shang qiu,shang qiu shi
    Nanchong;CN;;Asia/Shanghai;lam-chhiong-chhi,nao,nam sung,nan-cchung,nanchung,nang-chung,shunking,nan chong,nan chong shi,nanchung si,nanchwng
    Tainan;TW;;Asia/Taipei;dai-nang,gjai nam,kota tainan,tnn,tai-lam-chhi,tai-wan-foo,tainan city,tainanas,tajnan,tajnano,taynam,tchaj-nan,teynen shehiri,thoi-nam-su,tai nan,tai nan shi,tainan si,taynan,thi hnan,đai nam
    Kaduna;NG;;Africa/Lagos;kad,kadun,kaduno,ka du na,kadouna,kadwna,qdwnh
    Omdurman;SD;;Africa/Khartoum;omdoerman,omdourman,omdurmana,omdurmanas,umm durman,am drman,ama daramana,en tu man,omduleuman,omdurmani,omudouruman,xxm de xr man
    Davao;PH;;Asia/Manila;ciudad ti davao,dvo,dakbayan sa davao,davaa,davao city,davao lakanbalen,davao stad,lungsod ng dabaw,syudad han davao,da wo shi,dabao,dafaw,davawo,dawaw,dawayw syty
    Thāne;IN;;Asia/Kolkata;tane,tanna,thana,tkhana,tkhane,ta na,tanh,tany,thyn
    Iztapalapa;MX;;America/Mexico_City;delegacion iztapalapa,delegazione iztapalapa,istapalapa,ixtapalapa,iztaoalaoa,iztapalapan,yi si ta pa la pa
    Diyarbakır;TR;;Europe/Istanbul;diyarbakir,amed,amida,diy,diarbekir,diarbekr,diari-bekir,dijarbakir,dijarbakira,dijarbakiro,dijarbakyr,dijarbakyras,dijarbekir,dikranakerd,diyarbekir,diyarbekr,diyarbekır,diyaribakir,diyaribekir,diyarıbakır,diyarıbekir,dyjarbakyr,ntigiarmpakir,tigranakert,di ya ba ke er,diarbakiri,diyaleubakileu,diyarabakira,diyaribakiri,diyarubakuru,dyar bkr,dyarbkr
    Santa Cruz de la Sierra;BO;;America/La_Paz;ciudad santa cruz,ciudad de santa cruz de la sierra,srz,santa cruz,santa cruz da serra,santa kruz de la sijera,santa-krus-de-la-sierra,santa-kruzo,santa kruja de la siyera,santa krwz dy la syra,santakurusu,snth qrws dh lh syyrh
    Vadodara;IN;;Asia/Kolkata;bdq,baroda,vadadara,vadodarae,vadodaro,vantontara,vapadedara,ba luo da,badodala,barodara,bhadodara,fadwdara,radodara,vadeadara,varodara,vatotara,vuadodara,wa duo da la,wadwdara,wdwdrh,wtho thra
    Adana;TR;;Europe/Istanbul;ada,adane,adano,adhanah,antioch on sarus,antiocheia,atana,edene,seyhan,a da na,adnt,xa da na,yadana
    Nanyang;CN;;Asia/Shanghai;lam-iong-chhi,nny,nam duong,nan-jang,nan-yang-shih,nang-iong,nanjang,nanyan,nanyang i henan,nenyang shehiri,nan yang,nan yang shi,nan-yang si
    Abu Dhabi;AE;;Asia/Dubai;a-pu-that-pi,aebu saby,auh,aboe dhabi,abou dabi,abu dabi,abu dabis,abu daby,abu daibi,abu dhabi island and internal islands city,abu dhabi emiraat,abu zabi,abu zaby,abu zabye,abu zabyo,abu-dabi,abu-dabi khot,abu-dabio,abu-dzabi,ampou ntampi,ebu dabi,ebu dhabi,a bu zha bi,abudabi,abudhabi,abw zby,abwzby,aputapi,jzyrt abwzby wjzr dakhlyt akhry,xa bud abi,abu saby,əbu-dabi
    Palembang;ID;;Asia/Jakarta;kota palembang,kutha palembang,plm,palembangas,palembanq,palimbao,pelembang,balymbanj,jiu gang,ju gang,pa lem bang,palembanga,pallembang,palmbang,palymbang,parenban
    Sharjah;AE;;Asia/Dubai;al sharjah,ash shariqa,ash shariqah,ash-shariqah emiraat,charjah,shj,sardza,sardzsa,sarika,sarja,sarjo,sarza,schardscha,shardza,shardzha,shardzha kuorat,sharga,sharijah,shariqah,sharja,sharjah city,szardza,xarja,xarjah,alsharqt,amart alsharqt,carja,charc ah,mdynt alsharqt,saraja,sarajaha,sharija,sharjh,sharuja,syaleuja,xia er jia
    Bhopal;IN;;Asia/Kolkata;bho,bhojpal,bhopala,bhopalas,bhopalo,bkhapal,bkhopal,bopal,bo pa er,boparu,bwbal,bwpal,popal
    Jiangmen;CN;;Asia/Shanghai;chiang-men,chiang-men-shih,dziangmenas,dzjanmun,geng-muong,giang mon,gjanmen,hsin-hui,hsin-hui-hsien,kang-mng-chhi,kong-mun-su,kongmoon,kongmoon city,kongmun,pakhai,sunwui,tiang-men,wom moon,zbd,jangmeon si,jiang men,jiang men shi,jyangmn,jyangmyn,zhyangmn,đangmen
    Benin City;NG;;Africa/Lagos;bni,benim,benin,benin siti,benin by,benin-sici,benin-siti,benin-stadt,benin-stad,beninas,beninborg,beninurbo,ciudad de benin,ilu benin,kota benin,magaalaa benin,magaalada benin,shakhri benin,thanh pho benin,bei ning cheng,beni n si ti,benina sahira,benina siti,beninshiti,beninsiti,bnyn,bnyn syty
    Jiangyin;CN;;Asia/Shanghai;chengjiang,chengjiang jiedao,chiang-yin,chiang-yin-hsien,jiangyin shi,kiang ying,kiangyin,cheng jiang,cheng jiang jie dao,jiang yin shi
    Fuyang;CN;;Asia/Shanghai;fug,fou-yang,fou-yang-hsien,fowyang,fowyang-hsien,fu-jang,fu-yang-shih,fujan,fuyan,hu-iong-chhi,inchzhou,paiu-iong,phu duong,puyanghsien,ruyin,ying-chou,yingchow,yingchow-fu,fu yang,fu yang shi,fwyang,puyang si
    Montréal;CA;Quebec;America/Toronto;lungsod ng montreal,monreal,monreala,monrealis,monreyal,mons regius,mont-real,montreal - montreal,montreal city,montreali,montrealo,ymq,meng te li er,monreali,monteuliol,montorioru,mwntral,mwntryal
    Bayan Nur;CN;;Asia/Shanghai;bajan nur,ba yan nao er shi
    Chengtangcun;CN;;Asia/Shanghai;tehnchzhou,teng xian,tengzhou,tengzhou shi,cheng tang cun,teng zhou,teng zhou shi
    Maracaibo;VE;;America/Caracas;mar,marakaaya,marakaibas,marakaibo,marakaimpo,marakajba,marakajbo,marakaybo,marakaypu,ma la kai bo,ma ra ki bo,malakaibo,marakayabo,marakaybw,marakayibo,marakayybw
    Chaozhou;CN;;Asia/Shanghai;caodzou,caogou,cchao-cou,chaochow,chaochowfu,chaochzhou,chaodzou,chaotsjou,chau chu fu,chauchow,chheu-chu-su,dieu-ciu,swa,tio-chiu-chhi,trieu chau,chao zhou,chao zhou shi,chaojeou si,chawzhw,chawzhww,tæciw
    Minsk;BY;;Europe/Minsk;msq,mensk,miensk,minsc,minscum,minsk osh,minska,minskaj,minskas,minsko,minszk,myensk,myenyesk,ming si ke,ming si ke shi,minseukeu,minsuku,mnsk,mynsk,mynsq,mynysky
    Budapest;HU;;Europe/Budapest;bud,boedapes,boedapest,boudapes,boudapeste,budaipeist,budapescht,budapeshha,budapesht,budapesht osh,budapesta,budapestas,budapeste,budapesti,budapestinum,budapesto,budapeszt,budimpeshta,budimpesta,ofen-pest,pest,bu da pei si,budapaisata,budapeseuteu,budapesrr,budapesuto,bwdabst,bwdabyst,bwdapst,bwdpst,putapest
    Qingyuan;CN;;Asia/Shanghai;cching-juean,chheng-oan-chhi,chhin-yen-su,ching-uong,qingcheng,thanh vien,tsingyuan,tsingyun,tsingyunhsien,ching-wian si,chngywan,chyngywan,kyngwan,qing yuan,qing yuan shi,cching-juan
    Tai’an;CN;;Asia/Shanghai;taianfu,tai an shi
    Rasapūdipalem;IN;;Asia/Kolkata;raspari palao,visakhapatnam
    Pimpri-Chinchwad;IN;;Asia/Kolkata;pimpri chinchwad,pimpri-chinchvad,pimpri-cincvad,pimpri-csincsvad,pimpris-cincvadas,pimpry-chynchvad,bin bu li jin jie wo de,pimpari cinacaraada,pimpari cincavada,pimpari-cincavada,pimpeulichinchiwadeu,pimpiri-cincvatu,pympry-chynchwad
    Caloocan;PH;;Asia/Manila;caloocan city,kalookan,kalukan,lungsod ng caloocan,jia luo kan,kallokan,karokan
    Warsaw;PL;;Europe/Warsaw;barsobia,paris of the north,phoenix city,varsa,varsava,varsavia,varsavja,varsawa,varshava,varshavae,varsja,varso,varsova,varsovia,varsovie,varsovio,varssavi,varsuva,w-wa,waw,warsawa,warschau,warskou,warszaw,warszawa,wawa,wwa,baleusyaba,hua sha,vorso,warsw,warushawa,wrsh,wrshw,wrsw,wxrsx
    Soweto;ZA;;Africa/Johannesburg;mpanzaville,souehto,soueto,sovetas,soveto,coyitto,so we to,sovhito,soyeto,suo wei tuo,swwtw,swwytw,swytw
    Semarang;ID;;Asia/Jakarta;kota semarang,kutha semarang,srg,samarang,semarangas,semaranq,cemaran,san bao long,san ma leng,se ma rang,semarangi,seumalang,smarang,sumaran,symarang,symaranj
    Puebla;MX;;America/Mexico_City;angelopolis,byen puebla,cuetlaxcoapan,ehroika-puehbla-deh-saragosa,heroica puebla de zaragoza,lungsod ng puebla,pbc,pouempla,puebl,puebla city,puebla de saragosa,puebla de zaragoza,puebla de los angeles,pueblo,puehbla,puehbla-de-saragosa,puehblae-de-saragosae,bwybla,pu ai bu la,puebeulla,puebura,puyebala,pwybla,pwybla  pwybla
    Vienna;AT;;Europe/Vienna;bec,bech,becs,bienne,dunaj,fiena,vie,veen,vena,viden,vieden,vien,viena,vienne,vieno,viin,vin,vinarborg,vindobona,vine,viyana,vjena,vjenna,vyana,wean,wene,wenen,wieden,wien,wjedzyn,bienna,bin,fyyna,uin,wei ye na,weiynna,wyn,wynh
    Barcelona;ES;;Europe/Madrid;bcn,barcellona,barcellonn-a,barcelone,barcelono,barceluna,barcełona,barcillona,barcino,barkelone,barseloana,barselon,barselona,barselonae,barselono,barseluna,barseluona,barslon-a,bartzellona,bartzelona,barzelona,baselona,lungsod ng barcelona,parselona,ba sa long na,ba sai long na,ba sai luo na,baleusellona,balsaleana,bar se lon a,barasilona,barsilona,barslwn,barslwna,barsylwna,baruserona,brshlwnt,brzlwnh,la ciudad condal,parcelona
    Patna;IN;;Asia/Kolkata;new patna,pat,patna new city,patnao,ba te na,batna,pat na,patana,pateuna,patona,ptnh
    Mosul;IQ;;Asia/Baghdad;al mawsil,al mosul,al musil,masul,mausilium,mosel,mosoel,mosouli,mossoul,mossul,mosul khot,mosula,mosulas,mosulo,moszul,mousl,moussoul,musil,musił,musul,musıl,osm,almwsl,mo su er,mo sul,mocul,mosala,mosuli,mosuru,mwsl,mwswl
    Kallakurichi;IN;;Asia/Kolkata;kallakurikkhi
    Kampala;UG;;Africa/Kampala;campala,ikampala,kla,kaempaala,kambaala,kampal,kampalo,kanpala,kam pa la,kambala,kampalla,kan pa la,kanpara,kapala,kmbala,kmpala,qmplh
    Changshu;CN;;Asia/Shanghai;chanshu
    Rabat;MA;;Africa/Casablanca;rba,raba,rabata,rabatas,rabato,rabatum,rabot,rampat,rbat,al-rabat,al-ribat,alrbat,ar-rabat,ar-ribat,la ba,la ba te,labateu,raba t,rabota,rapat
    Recife;BR;;America/Recife;arrecife,fernambucum,mauricea,pernambuco,rec,recifo,rehsifi,resife,resifi,hesiphi,hesipi,lei xi fei,li si fei,re sifi,recihpi,reshife,resiphe,resipi,risifi,rsyph,rysyf,rysyfy
    Phoenix;US;Arizona;America/Phoenix;east phoenix,feniks,fenikso,finiks,finiksa,finiksas,finiksos,foinix,hellings mill,hoozdoh,mill city,phx,peniki,phenix,phoeniks,pumpkinsville,salt river,smith station,smith station phenix,smiths station,feng huang cheng,fenikkusu,finikasa,fynks,fynyks,fynyks  aryzwna,phiniks,phiniks nagaram,phiniksa,pinigseu,piniks,piniksi,pnyqs,pynyqs
    Suzhou;CN;;Asia/Shanghai;su-hsien,suchow,suchzhou,suxian,su zhou shi
    Ecatepec de Morelos;MX;;America/Mexico_City;ecatepec,ecatepec morelos,ehkatehpek-deh-marehlas,ehkatepek-de-morelos,ekatepek de morelos,ekatepek-de-morelos,ekatepeko,morelos,san cristobal,san cristobal ecatepec,san cristobal ecatepec de morelos,ai ka te pei ke de mo lei luo si
    Lu’an;CN;;Asia/Shanghai;llq,liu-an,liu-an-hsien,liuanchow,liu an,liu an shi
    Valencia;VE;;America/Caracas;balenzia,vln,valencio,valens,valensi,valensia,valensii,valensija,valensiya,valentia,valentzia,valincia,ba lun xi ya,ballensia,barenshia,bhyalensiya,blnsyt,valenisiya,velensiya,walnsya,walnsya  wnzwyla,wlnsyh
    Ludhiana;IN;;Asia/Kolkata;luh,ludhijana,ludijana,ludkhiana,ludkhijana,lu di ya na,ludhiyana,lutiyana,rudiana,rudiyana
    Yancheng;CN;;Asia/Shanghai;diem thanh,jancengo,jancheng,jen-ccheng,jenchun,sieng-siang,ynz,yancheng city,yan cheng,yan cheng shi,yanchng,yencheong si,ynchyng
    Novosibirsk;RU;;Asia/Novosibirsk;cen ceper,nobosimpirsk,novasibirsk,novo-nikolaevsk,novo-nikolaievsk,novonikolaevsk,novonikolayevsk,novosibir,novosibirscum,novosibirska,novosibirskaj,novosibirskas,novosibirsko,novosimpirsk,novossibirsk,novoszibirszk,nowosibirsk,nowosibirski,nowosybirsk,ovb,no wo sibiskh,nobhosibiraska,nobosibileuseukeu,novosibirasaka,novosibirisiki,novuoshibirusuku,nwbwsybyrsq,nwfwsybyrsk,nwwsybrsk,nwwsybyrsk,nwwwsbrsk,xin xi bo li ya
    Erbil;IQ;;Asia/Baghdad;arbeel,arbela,arbil,arvila,ebl,ermpil,hawler,hewler,irbil,viloati arbil,ai er bi lei sheng,arbyl,arubiru xian,ərbil
    Fukuoka;JP;;Asia/Tokyo;fuk,fucuoca,fukuoka-shi,fukuokashi,fukuoko,hukuoka,fu gang,fu gang shi,fwkwka,hukuoka si
    Taizhou;CN;;Asia/Shanghai;tzr,tai-ciu,taichow,taitsjou,taizhou shi,taizhou i jiangsu,tajchzhou,tajdzhou,tajdzou,tajgou,tchaj-cou,teyju shehiri,thai chau,thai-chiu-chhi,yty,tai zhou,tai zhou shi,taijeou si,tayyzhw  jyangsw,tayzhw
    Daqing;CN;;Asia/Shanghai;an-ta,an-ta-shih,anda,dqa,dacing,dachin,dacin,dacyn,dai-keng,daqing city,gjai khanh,sartu,ta-cching,taching,tai-kheng-chhi,da qing,da qing shi,daching si,dachyng,dakyng
    Kisangani;CD;;Africa/Lubumbashi;fki,kisanganis,singitini,stanleystad,stanleyville,ji sang jia ni,kisang-gani,kisanigani,ksngany,kysangany,kysanjany
    Manila;PH;;Asia/Manila;city of manila,dakbayan sa manila,lungsod ng maynila,mnl,mainile,manila city,manilae,manilla,manillah,manille,manilo,manyl,maynila,menila,ma ni la,manira,manyla,mnila,mnylh,myanila
    Wuhu;CN;;Asia/Shanghai;bu-ho-chhi,ouhu,u-hu,ukhu,vu ho,vuhu,vukhu,whu,wu-chu,wu-hu-hsien,wu-hu-shih,wuhu shi,uhu si,waha,wu hu,wu hu shi,wwhw
    Santiago de Querétaro;MX;;America/Mexico_City;ciudad queretaro,kepetapo,keretaro,qro,queretaro,queretaro city,queretarum,santiago tlachco,santiago nte keretaro,santiagu di queretaro,santijago de keretaro,santjago de keretaras,santjago de keretaro,ke lei ta luo,keletalo,kere ta ro,krtarw  krtarw,kwartarw  kwartarw,qrtrw,saintiyago de kveretaro,sanitiyago de keritaro,santiyago de keretaro,santyaghw dy kwyrytarw
    Dazhou;CN;;Asia/Shanghai;dax,dachzhou,dak-ciu,daxian,gjat chau,sui-ting,sui-ting-fu,suting,suydin,ta-cou,ta-hsien,tat-chiu-chhi,that-chu-su,da zhou,da zhou shi,dajeou si,dazhw,dazhww  sychwan
    León de los Aldama;MX;;America/Mexico_City;bjx,ciudad de leon,leon,leon guanajuato,leon de los aldamas,reon
    Makkah;SA;;Asia/Riyadh;a meca,la meca,la mecca,la mecque,macoraba,maekkae,makka,makkah al mukarramah,makkah al mukarraman,makkah al-mukarramah,meca,mecca,mecka,meice,meka,mekao,meke,mekka,mekkah,mekke,mekko,mai jia,mak kah,maka,mkh,mkt,mkt almkrmt
    Philadelphia;US;Pennsylvania;America/New_York;coaquannock,fi-sang,filadelfi,filadelfia,filadelfiae,filadelfie,filadelfii,filadelfija,filadelfijo,filadelfio,filadelfiya,filadelfiye,ga-na-ta-jen-go-na,phl,phila,philadelpheia,philadelphie,philly,quequenakee,fei cheng,fi la delfeiy,firaderufia,fyladlfya,fyladlfya  pnsylwanya,philadelaphiya,philadelphiya,piladelpia,pilatelpiya,pilladelpia,pyldlpyh
    Phnom Penh;KH;;Asia/Phnom_Penh;krong chaktomuk,nam van,nam-vang,nom pen,pnh,phnom pen,phnom-penh,phnompen,phnompenh,phnum penh,phnum peny,phon phen,pnom pen,pnom pene,pnom penh,pnompen,pnompena,pnompenis,pnompeno,ville de phnom penh,bnwm bnh,fnwm pn,jin bian,namapenha,panoma pena,peunompen,phnm pen,phnmpey,pnwm pn,punom pen,punonpen
    Guilin;CN;;Asia/Shanghai;guejlin,guilin shi,gujlin,gveilinz,kwl,kuei-lin,kuei-lin-shih,kuej-lin,kui-lim-su,kweilin,kweilin-hsien,lin-kuei,lin-kuei-hsien,lin-kwei,que lam,gu-ilin si,gui lin,gui lin shi,kuy hlin
    Damascus;SY;;Asia/Damascus;al-sham,an damaisc,cham,dam,damas,damasc,damasch,damasco,damascu,damasek,damashq,damasiko,damask,damaska,damaskas,damasko,damaskos,damaskosy,damasku,damaskus,damaszek,damaszkusz,dameski,dammeseq,damsyik,dimaejk,dimaesq,dimashk,dimashk al-sham,dimashku,dimashq,dimeshki esh sham,dimishiq,dimishku,dimishq,dimajk,dimasq,domas,esh sham,kamakeko,ndamako,sam,d mshq,da ma shi ge,damasaka,damasakasa,damaseukuseu,damaskasa,damasukasu,dameska,damiska,dimisqu,dmshq,dmsq,drmswq,timisku
    Quetta;PK;;Asia/Karachi;ketta,kotah,kueta,kveta,kveto,kvetta,kwatah,kweta,shal,shalkot,uet,khewt ta,koyeta,kuetta,kui da,kuvetta,kuweta,kverra,kwyth
    Zhaoqing;CN;;Asia/Shanghai;cao-cching,chao-chou,chao-king,chzhaocin,dieu-keng,dzaocing,kao-yao,kao-yao-hsien,koyiu,koyiu-hsien,koynihsien,sau-khin-su,shiu hing,shiuhing,shiuhingfu,tiau-kheng-chhi,trieu khanh,jaoching si,zhao qing,zhao qing shi,zhawchng,zhawchyng,zhawkyng
    Onitsha;NG;;Africa/Lagos;onicha,onicjo,qni,ao ni cha
    Mianyang;CN;;Asia/Shanghai;bian-iong-chhi,mig,mianyang shi,mien duong,mien-chou,mien-jang,mien-yang,mien-yang-hsien,mienchow,mieng-iong,mienjan,mjenjang,mian yang,mian yang shi,myanyang,myen-yang si
    Auckland;NZ;;Pacific/Auckland;akl,aucland,aucopolis,auklando,awklanda,oklan,okland,oklandas,oklant,oklend,oklenda,tamaki-makau-rau,akalainda,akalyanda,akland,aklant,aklnd,ao ke lan dou hui qu,awkland,awklnd,okalanda,okalenda,okeullaendeu,oklainda,okurando,xokh lænd,yavkland
    Isfahan;IR;;Asia/Tehran;aspadana,dakbayan sa esfahan,esfahan,esfahano,esfehan,espahan,gabai,gay,ifn,isbahan,isfachan,isfahana,isfahanas,isfahanum,isfahon,isfakhan,isfehan,ispahan,iszfahan,kota isfahan,spahan,yahudiya,yspyhan,al-yahudiya,asfhan,aysfahan,esaphahana,esufahan,icupakan,isafahana,iseupahan,isphahana,xis fa han,yi si fa han
    Wanzhou;CN;;Asia/Shanghai;vanzhou,wan zhou qu
    Astana;KZ;;Asia/Almaty;ak-mola,akmola,akmolinsk,aqmola,astano,asztana,bozok,cilinograd,nqz,noer-soeltan,nour-soultan,nur-soltan,nur-sultan,nur-sultano,ostona,qaraotkel,tse,tselinograd,a si ta na,aseutana,astanh,astant,asutana,nwr sltan,nwrsltan,nwrswltan,yastana
    Harare;ZW;;Africa/Harare;arare,charare,hre,hararensis urbs,harareo,kharare,kharareh,salisbury,ha la lei,halale,harary,hrarh,hrary
    Monrovia;LR;;Africa/Monrovia;mlw,manrovija,monrobia,monrofia,monrovi,monrovii,monrovija,monrovio,monroviya,monrowia,manarobhiya,manroweiy,manrwwya,meng luo wei ya,monlobia,monrovhiya,mwnrwbyh,mwnrwfya,mwnrwwya
    Putian;CN;;Asia/Shanghai;buo-dieng,hinghwa,hinghwafu,hsing-hua,pchu-tchien,pho-chhan-chhi,phu gjien,phu-thien-su,putian shi,putjen,putyen shehiri,ho tian,ho tian shi,pu tian,pu tian shi,putyen si,pwtyan
    Kawasaki;JP;;Asia/Tokyo;cita de kawasaki,kauasaki,kavasaki,kavasakis,kavaszaki,kawasaki city,kawasaki si,kawasaki-chhi,chuan qi,chuan qi shi,gawasaki si,kawasaky,kawasaky  kanagawa,kha wa saki
    Goiânia;BR;;America/Sao_Paulo;ciutat de goiania,gyn,goiana,gojani,gojanija,gojas,goyania,goyaniya,gayaniya,ge ya ni ya,ghwyanya,gwyanya,gwyyanya,jwyanya,ko ya neiy
    San Antonio;US;Texas;America/Chicago;sat,san antonijus,san antonio de bejar,san antoniyo,san-antonia,san-antonio,sanantonio,sanctus antonius,can antoniyo,saen-antonio,saina entoniyo,san antwnyw,sena amtoniyo,sheng an dong ni ao
    Kobe;JP;;Asia/Tokyo;kobe-chhi,kobe-shi,kobeh,kobeo,kompe,lungsod ng kobe,gobe si,kaube,kho bea,kope,koubeshi,kwbh,qwbh,shen hu,shen hu shi
    Jinzhou;CN;;Asia/Shanghai;cam chau,chien-hsien,chin,chin-chou,chin-chou-shih,chin-hsien,chinchow,dzindzou,ging-ciu,gjingou,jnz,jintsjou,kim-chiu-chhi,kinchou,kintschou,tin-cou,dzinjou,jin zhou,jin zhou shi,jinjeou si,jnzhww,jynjw
    Stockholm;SE;;Europe/Stockholm;estocolm,estocolme,estocolmo,estocolmu,estokolma,estokolmo,holmia,sto,stjokolna,stoccholm,stoccolma,stockholbma,stockolm,stocolm,stocolma,stokcholme,stokgolm,stokholm,stokholma,stokholmas,stokholmi,stokholmo,stokkholm,stokkholmur,stokkolma,stokolm,stuculma,stuokhuolms,sztokholm,tukholma,astkhlm,satakahoma,seutogholleum,si de ge er mo,stakahoma,stokahoma,stwkhwlm,stwqhwlm,stxkholm,sutokkuhorumu
    Ciudad Juárez;MX;;America/Ciudad_Juarez;altepetl juarez,cjs,chuaresas,el paso del norte,huaresa,juarez,juarezo,lungsod juarez,paso del norte,sioudad chouares,siudad chuaresas,siudad khuares,sjudad khvarez,syudat xuares,hua lei si cheng,siudad-khuaresi,siudadeuhualeseu,sywdad khwaryz
    Cần Thơ;VN;;Asia/Ho_Chi_Minh;kan tho,kan tkho,vca,kaina tho,kan thw,kana tho,kani to,kanto,kantw,kyana tho,qin ju shi
    Munich;DE;;Europe/Berlin;lungsod ng muenchen,lungsod ng munchen,muc,minca,minche,minga,minhen,minhene,minkhen,miunchenas,miwnix,mjunkhen,mnichov,mnichow,monachium,monacho,monaco de baviera,monaco di baviera,monaco e baviera,monacu,monacu di baviera,monacum,muenchen,muenegh,muenhen,muenih,munchen,munhen,munic,munich ed baviera,munih,munike,munique,munix,munkeno,munkhen,mynihu,myunxen,munegh,mi wnik,miunkheni,miyunik,miyuniki,mu ni hei,mwinhen,mwnkh,mwnykh,mynkn,myunhen,myunik,myunikha,myunsena,mywnkh,mywnykh
    Khulna;BD;;Asia/Dhaka;hulna,kkhelna,kkhulna,kulna,kulno,xulna,khulana,khwlna,khwlnh,ku er na shi,kuruna
    Belém;BR;;America/Belem;bel,belem do para,belemo,belen,belena,belenas,bethlehem,para,santa maria de belem do grao para,vele,bei lun,belema,beleng,beleni,belleng,beren,blm,bylym
    Yekaterinburg;RU;;Asia/Yekaterinburg;catharinoburgum,ekaterimburgo,ekaterinbourg,ekaterinburg,ekaterinburgo,jekaterinburg,jekaterinburga,jekaterinburgas,jekaterinenburg,jekaterynburg,jekatyerinburg,svx,sverdlovsk,sverolovsk,yekaterinburq,ekaterinburuku,iyekaterinabarga,ye ka jie lin bao,yekatelinbuleukeu,yekaterinabaraga,yekaterinabarga,ykatrnbrg,ykatrynbrg,ykatrynbrj,yqtrynbwrg
    Porto Alegre;BR;;America/Sao_Paulo;poa,porto alegri,porto alenkre,porto de sao francisco dos casaes,porto-alegro,portu-alegre,portu-alegri,portu-alegry,portualegri,portus alacer,puerto alegre,a lei ge li gang,bwrtw alyghry,parto alegre,poleutuallegeuli,porato alegare,portu alegri,pwrtw algrh,pwrtw alygry
    Manhattan;US;New York;America/New_York;borough of manhattan,manatans,manathans,manathas,manathes,manatte,manhatano,manhattanville,mankhetten,mannahattan,menathans,maenhaeteun,man ha dun,manhatn,mnhtn,mæn hat tan,nyc
    Nashik;IN;;Asia/Kolkata;isk,nasik,nasikas,nasiko,naszik,na xi ke,nacik,nashiku,nashk,nasika,nasikeu,nask,nasyk
    Taizhou;CN;;Asia/Shanghai;tai-chiu-chhi,taitsjou,taizhou shi,taizhou i zhejiang,tajchzhou,tchaj-cou,thai chau,thoi-chu-su,tai zhou,tai zhou shi,taijeou si
    Asunción;PY;;America/Asuncion;asu,asounsion,asounsyon,asounthion,assumptio,assuncao,assuncion,asunciono,asunsaun,asunsion,asunsjon,asunsjona,asunsjonas,asunson,asunsyon,asunsyun,gunung berapi asuncion,la muy noble y leal ciudad de nuestra senora santa maria de la asuncion,nuestra senora santa maria de la asuncion,paraguay,acunciyon,asnshn,asunshion,asunsioni,asunsiyona,aswnsywn,xa sun si xxng,ya song sen
    Yiwu;CN;;Asia/Shanghai;choucheng,i-wu,i-wu-hsien,yiw,yiwuhsien,yi wu,yi wu xian
    Zapopan;MX;;America/Mexico_City;sapapan,sapopan,sapopanas,sapopano,tzapopan,sa bo pan,sabwban  khalyskw,zapwpan  khalyskw
    Makassar;ID;;Asia/Makassar;djumpandang,kota makassar,macassar,makasar,makasaras,makasser,upg,udjung pandang,ujungpandang,makasaleu,makassaru
    Adelaide;AU;South Australia;Australia/Adelaide;adl,adalet,adehlaida,adelaida,adelaidae,adelaidis,adelajda,adelajdo,adelejd,edelaid,tarndanya,tarndarnya,a de lai de,aderedo,adilaid,adiled,adlayd,adylyd,aedeulleideu,aidileda,atileyit,edileda
    Quanzhou;CN;;Asia/Shanghai;cchuean-cou,chhien-chu-su,chin-chiang,chin-chiang-hsien,chinchew,chinchu,choan-chiu-chhi,chuanchowfu,chueenju shehiri,chuenju shehiri,ciong-ciu,ciuandzou,jjn,quantsjou,tsin-chiang,tsingkianghsien,tsinkiang,tuyen chau,zaitun,zayton,che wiyn cow,chwanzhw,chwianjeou si,chwynzhw,kwanzhw,quan zhou,quan zhou shi,tshwantshw,cchuan-cou
    Madurai;IN;;Asia/Kolkata;ixm,madura,maduraj,madurajus,mathurai,m thu ri,ma du lai,madhura,madhurai,madourai,madulai,madwray,maturai,mdwray,mdwrayy
    Jinhua;CN;;Asia/Shanghai;chin-hua,chin-hua-hsien,chin-hua-shih,ging-hua,jhr,jinhua shi,kim hoa,kim-fa-su,kim-hoa-chhi,kinhwa,kinhwa-hsien,kinhwafu,tin-chua,jin hua,jin hua shi,jin hua xian,jinhwa si,jynhwa
    Kyoto;JP;;Asia/Tokyo;kejuots,kijota,kiotas,kioto,kjoto,kyoto-shi,kyotu,kyotum,lungsod ng kyoto,quioto,uky,gyoto si,jing dou,jing dou shi,kheiyw toa,kiyoto,kiyotto,kyeattea,kyouto,kyoutoshi,kywtw,qywtw
    Cixi;CN;;Asia/Shanghai;cxd,cixi city,cixi shi,cysi,hu-shan-chen,hushan,xushan,xushan jiedao,ci xi,ci xi shi,hu shan,hu shan jie dao
    Changde;CN;;Asia/Shanghai;cgd,cangde,cchang-te,chandeh,changde shi,changteh,changteh-hsien,siong-daik,siong-tek-chhi,song-tet-su,thuong gjuc,wuling,chang de,chang de shi,changda,changdeo si,changdy
    Kuala Lumpur;MY;;Asia/Kuala_Lumpur;federal territory of kuala lumpur,gizlungzpoh,kul,kouala loumpou,kouala loumpour,kuala lumpor,kuala-lumpur,kuala-lumpuro,kualae-lumpur,kualalumpura,kvala lumpuras,wilayah persekutuan kuala lumpur,ji long po,kaulalampur,kawlalampexr,kolalampur,kuallalumpuleu,kuararunpuru,kuyalalamapura,kvalalampura,kwala lambwr,kwala lmpwr,kwalalampwr,kwalalmbwr,kwalalmpwr,kwalalwmpwr
    Kayseri;TR;;Europe/Istanbul;asr,caesarea,caesarea in cappadocia,casarea,cearee,cesarea,cesarea de capadocia,cesarea in cappadocia,cesaree,eusebeia,gayseri,kaisareia,kaisaria,kaisarie,kaisarije,kaiseri,kaiseris,kaisserieh,kaizarie,kajseri,kajsery,kesaria,khuajseri,mazaca,qaisariye,qayseri,kai sai li,kaiseli,kayaseri,kayiseri,ki se ri,qysry,qysryh,qysryt,qyysry
    Kaifeng;CN;;Asia/Shanghai;kai feng,kai-feng fu,kai-hung,kajfehn,kajfen,kajfeng,kajfyn,kayfin,kchaj-feng,keyfeng shehiri,khai phong,khai-hong-chhi,kai feng shi,kaipeong si,kayfng,kayfngh,kayfyng,khi feing
    Karaj;IR;;Asia/Tehran;heredi,karadj,karadje,karadsch,karadz,karadzs,karago,karatz,karej,kerec,keredi,keredzas,keredzh,kerezh,leredi,pyk,qkc,qasabeh-e karaj,ka la ji,kairaija,kalaji,karaji,kha rac,krj,kyaraji,qasabihi karaj
    Kathmandu;NP;;Asia/Kathmandu;catmandu,catmandum,ktm,kantipur,kantipura,katemandu,kathmandau,kathmandou,katmando,katmandoe,katmandou,katmandu,katmanduo,katmantou,khatmandu,jia de man dou,kateumandu,kath manthu,kathamadaum,kathamadaum mahanagarapalika,kathamadu,kathamandu,katmandw,katmandww,katmantu,katomanzu,qtmndw,yem jilla
    Daejeon;KR;;Asia/Seoul;daejeon-si,daejon,daiden,daigono,qtw,taejon,taiden,tehdzhon,tetyan,thai-tyen,da tian guang yu shi,daejeongwang-yeogsi,daejeonsi,dayijoni,dayjywn
    Baoji;CN;;Asia/Shanghai;baoczi,pji,bao ji,bao ji shi,baoji si,bawzhy
    Suqian;CN;;Asia/Shanghai;sutsien,sutsienhsien,su qian shi
    Liuzhou;CN;;Asia/Shanghai;lzh,lieu chau,linzhou,liou-cou,liu-chiang,liu-chou,liu-chou-shih,liuchow,liuchowfu,ljuchzhou,ljudzou,mapinghsien,liu zhou,liu zhou shi,lyujeousi,lywshw
    Tirunelveli;IN;;Asia/Kolkata;nellai,tinnevelli,tinnevelly,tinnevelly junction,tirunelweli,di lu nei er wei li,tilunelbelli,tirunalaveli,tirunelabeli,tirunelaveli,tiruneruvueri,trwnlwyly,tyrwnlfly,tyrwnlwly,tyrwnlwyly,tyrwnylwyly
    Konya;TR;;Europe/Istanbul;conia,gonea,gonia,iconio,iconium,ikonio,ikonion,ikoniow,kya,koni,konia,konieh,konija,konja,konjao,kuniyah,qonia,qonya,qonye,ke ni ya,qwnyh,qwnyt
    Zhangjiagang;CN;;Asia/Shanghai;cjk,chzhanczjagan,sha-chou,shazhou,yang-she-chen,yang-she-ying,yangshe,zhangjiagang shi,zhang jia gang,zhang jia gang shi
    Hanjishart;IN;;Asia/Kolkata;
    Hanjishart;IN;;Asia/Kolkata;
    Agra;IN;;Asia/Kolkata;agr,agra - agara,agro,aqra,lungsod ng agra,a ge la,agara,ageula,agura,akra
    South Tangerang;ID;;Asia/Jakarta;south tangerang city,tangerang selatan,tangerang-selatan
    Tabriz;IR;;Asia/Tehran;davrez,dawrez,tbz,tabrez,tabreze,tabrezion,tabris,tabrizo,taebris,taebriz,tampriz,tauris,tawrez,tebriz,tebriza,tebrizas,tehbryz,tewrez,toewriz,towriz,da bu li shi,ta bris,tabareza,tabariza,tabeulijeu,taburizu,tavrizi,tbryz
    Kharkiv;UA;;Europe/Kyiv;carcovia,charcovia,charkiv,charkiw,charkov,charkovas,charkow,hrk,harkiv,harkiva,harkivo,harkov,harkova,jarkov,kharkov,xarkov,ha er ke fu,haleukiu,harikofu,hkarrkeb,hrqwb,kaleukipeu,kalipeu,kharkwf
    Xinyang;CN;;Asia/Shanghai;hsin-yang,hsin-yang-hsien,hsin-yang-shih,sinyang,sinyang-hsien,xai,xyw,shynyanj,sin-yang si,xin yang,xin yang shi
    Jinjiang;CN;;Asia/Shanghai;ceng-gong,chin-chiang,chin-kang-chhi,jjn,jinjiang shi,qingyang,qingyang zhen,tan giang,tsin-kong-su,jin jiang,jin jiang shi,jinjang si,jnjyang,jnjyang  fwjyan,jynjyang,qing yang,qing yang zhen
    Faridabad;IN;;Asia/Kolkata;faridabadas,faridabado,farydabad,qnf,frydabad,pharidabada
    Bozhou;CN;;Asia/Shanghai;bzj,bac chau,bochzhou,bok-ciu,boxian,po-cou,po-hsien,pochow,pok-chiu-chhi,bo zhou,bo zhou shi,bojeou si,bwjwa,bwzhw,bwzhww
    Qujing;CN;;Asia/Shanghai;cchue-ting,cjujczin,khiok-cheng-chhi,khuc tinh,ku-tsing-fu,kuoh-ceng,kutsing,kutsinghsien,nan-ning,qujing hiria,chu cing,chwijing si,chwjng,qu jing,qu jing shi,cchu-ting
    San Diego;US;California;America/Los_Angeles;didacopolis,graytown,lungsod ng san diego,new san diego,san,san diegas,san diegu,san dijego,san diyego,san miguel,san ntienko,san-diego,san-dieqo,san-dyega,sandjego,can tiyeko,saendiego,saendieigo,san diyago,san dyyghw,sana diyago,sandiego,sena diyego,sheng de ya ge,sn dygw,sn dyygw
    Gwangju;KR;;Asia/Seoul;gouanjou,gwangju kong-hek-chhi,gwangju-si,kwj,koshu,kosyu,kuandzhu,kuangju,kuangjuo,kvandzhu,kvandzu,kvangdzsu,kvangdzu,kvanju,kvanzhe,kwang-choo,kwang-dschu,kwangdzu,kwangju,quansua,ghwanghjw,goyanju,guang zhou,guang zhou guang yu shi,guang zhou shi,gvangaju,gwang jw,gwangjugwang-yeogsi,gwangjusi,gwangjw,gwanjw,kh wang cu
    Zhanjiang;CN;;Asia/Shanghai;chan-chiang,chan-chiang-shih,chankiang,fort bayard,hsi-ying,kwangchow,kwangchowan,kwangchowwan,tram giang,tsamkong,zha,zhanjiang shi,zhan jiang,zhan jiang shi
    Fushun;CN;;Asia/Shanghai;bu-sun-chhi,chiu-fu-shun,fus,fu-shan,fu-shun-hsien,fu-shun-shih,fu-sun,fushuncheng,fusjun,fusun,fusunas,fusuno,phu thuan,u-song,fu shun,fu shun shi,fusuna,fwshwn,pusun si,pwswn
    Rājkot;IN;;Asia/Kolkata;raj,radzhkot,radzkot,radzkotas,rajikotto
    Luoyang;CN;;Asia/Shanghai;honan,honanfu,lya,lac duong,lajan,lo-yand,lo-yang,lo-yang-hsien,lo-yang-shih,lojan,lojan shaary,lojang,lok-iong,lok-iong-chhi,luo-jang,luojan,luojang,luojangas,luojango,he nan fu,lk xei yng,loiani,luo yang,luo yang shi,lwoyang si,lwwyang,lwyangh,lwywyang
    Guadalajara;MX;;America/Mexico_City;atemaxac,gdl,gouadalachara,guadalajara i jalisco,guadalakhara,guadalaxara,gvadalachara,gvadalahara,gvadalaharo,gvadalakhara,gvadalakharae,qvadalaxara,gatalajara,ghwadalakhara,gua da la ha la,guadarahara,guyadalahara,gwadalahara,gwadalakhara  khalyskw,gwadallahala,gwwdlhrh,kwa da la ha ra
    The Bronx;US;New York;America/New_York;borough of bronx,bronks,bronkso,bronx
    Huế;VN;;Asia/Bangkok;choue,hui,huje,khjue,khjueh,khue,sun-fa-su,thanh pho hue,fue,hwyh,hyu,hyw,shun hua,shun hua shi
    Guankou;CN;;Asia/Shanghai;liu-yang-hsien,liujang,liuyang,liuyang shi,guan kou,liu yang,liu yang shi
    Milan;IT;;Europe/Rome;lungsod ng milano,mil,mailand,mediolan,mediolanum,mila,milaan,milana,milanas,milano,milanu,milao,mi lan,milani,millano,mirano,mylan,mylanw
    Najafgarh;IN;;Asia/Kolkata;nadzhafgarkh,najafgarli,najfargharh,na jia fu ga er,najafugaru,najaphagara,najaphagarha,najapkar
    Lianjiang;CN;;Asia/Shanghai;lei-pei,liancheng,lien-chiang,lien-chiang-hsien,limkong,limkong-hsien,lunkong,lian jiang
    N'Djamena;TD;;Africa/Ndjamena;fort-lamy,indschamina,ingamina,injamina,lamy,ndj,ndjamena,ndjemena,ndzamena,ndzhamena,ngameno,nigamina,tzamena,yamena,anjamna,anjamyna,anjmyna,en jia mei na,eunjamena,fwr lamy,njamena,njamyna,njmyna
    Handan;CN;;Asia/Shanghai;chan-tan,hdg,ham gjan,han-tan,han-tan-chhi,han-tan-hsien,han-tan-shih,handanas,handano,hang-dang,ham đan,khandan,han dan,han dan shi,handan si
    Bannu;PK;;Asia/Karachi;bnp,banu
    Yichang;CN;;Asia/Shanghai;che-keou-chan,gi-chhiong-chhi,i-cchang,i-chang,ican,ichan,ichang,jicang,jichang,nghi xuong,ngi-chiong,tung-hu,yih,aychang,ichang si,ychng,yi chang,yi chang shi
    Antananarivo;MG;;Indian/Antananarivo;antananarifo,antananarivu,antananariwo,antananaryvas,antananaryvu,antananarywa,antenenerivo,tnr,tana,tananaribe,tananarive,an ta na na li fu,anatananaribho,anrananarivea,antananalibo,antananaribho,antananaribo,antananarivho,antananaryfw,antananaryww,atananarivo,ta na na li fu,xan ta nana ri wo
    Heze;CN;;Asia/Shanghai;caozhou,che-ce,hza,ha trach,ha-tek-chhi,he-tse,ho-dek,ho-tse,ho-tse-shih,hotseh,hotseh-hsien,khece,khehczeh,ko-tse,ko-tse-hsien,tsaochowfu,he ze,he ze shi,heojjeo si,hzh,ka ze shi
    Guarulhos;BR;;America/Sao_Paulo;gru,qcv
    Abobo;CI;;Africa/Abidjan;abobo-gare
    Jamshedpur;IN;;Asia/Kolkata;cemsidpur,dzamsedpur,dzamsedpura,dzamsedpuras,dzamshedpur,dzhamshedpur,dzhamshehdpur,dzsamsedpur,gamsedpur,ixw,jamsedpur,jamshidpur,jarnshedpur,tatanagar,tzamsentpour,chamseth pu ra,gu mu xie de bu er,jamasedapura,jamcetpur,jamsedapura,jamshyd pwr,jamsyedeupuleu,jamushedopuru,jia mu xie de bu er,jmshdpwr,jmshyd pwr,jmshydbwr,jmshydpwr,zhe xue pu
    Douala;CM;;Africa/Douala;dla,doula,dual,duala,dualao,ntouala,douara,du a la,du xa la,dualla,duwala,duyala,dwala
    Antalya;TR;;Europe/Istanbul;ayt,adalia,andalia,antalia,antalija,antaliya,antaliyah,antalja,antaljo,antayla,atali,atalia,attalea,attaleia,attalia,nor adalia,olbia,satalia,an ta li ya,antallia,antaruya,yantalya
    Tbilisi;GE;;Asia/Tbilisi;tbs,tbilis,tbilisi osh,tbilisis,tbiliso,tbilissi,tbilisy,tbiliszi,tbilsi,tblisi,thbilisi,tibilisi,tiblisi,tiblissi,tiflis,tiphlida,tpilisi,triphelis,ttuplis,tıflis,di bi li si,karti,tblys,tblysy,tbylysy,teubillisi,tfls,tflys,thbi li si,tipilici,tobirishi
    Basrah;IQ;;Asia/Baghdad;al basrah,al-basra,bsr,bacora,basora,basra,bassora,bassorah,bassra,besre,busra,busrah,bussora,vasora,albsrt,ba shi la,ba si la,basara,basura,bsrh,bsrt,bzrh
    Dallas;US;Texas;America/Chicago;dfw,dalas,dalasa,dalasas,dalaso,dallas shaary,dallasium,ntalas,da la si,daelleoseu,dailasa,dalasi,dallasa,dallaseu,darasu,delasa,dæ llas,talas
    Saitama;JP;;Asia/Tokyo;saytama
    Niamey;NE;;Africa/Niamey;nim,niame,niamei,niamej,niameja,niamejus,niameo,nijamej,ni ya mei,nixame,niyame,niyami,nyamy
    Liupanshui;CN;;Asia/Shanghai;lpf,lek-buang-cui,liou-pchan-suej,luc ban thuy,liu pan shui,liu pan shui shi,lyupansu-i si,lywbanshyw,lywpanshay,lywpanshwyy
    Taguig;PH;;Asia/Manila;city of taguig,santa ana,tagig
    Maoming;CN;;Asia/Shanghai;bo-beng-chhi,chaozhou,maiu-ming,mao-ming,mao-ming-shih,maomin,mau danh,meu-miang-su,mao ming,mao ming shi,maoming si,mawmng,mawmyng
    Calgary;CA;Alberta;America/Edmonton;calgaria,kalgari,kalgario,kalgaris,kalgary,kalnkari,kalqari,kelgery,yyc,ka er jia li,ka jia li,kaelgeoli,kailagari,kalghary,kalgry,kalkari,karugari,kelgari,klgry,kyalgari,kylgry,qlgry
    Tripoli;LY;;Africa/Tripoli;aea,oea,tip,tarables,tarabulus,tarabulus al gharb,tarabulus el gharb,trables,trablus,triboli,tripili,tripol,tripole,tripolis,tripolo,tripoly,tripołi,tripul,tripuli,trypali,trypolis,de li bo li,tarabalasa,tarabulasa,teulipolli,tirippoli,toripori,trabls,trabls  lybya,trippeali,trypwly
    Madinah;SA;;Asia/Riyadh;al madina,al madinah,al madinah al munawwarah,al medina,al-madinah al-munawwarah,el medina,lathrippa,med,madina,madinah al-munawwarah,madinat,maedinae,mediina,medin,medina,medinae,medine,medino,medyna,medzina,yathrib,almdynt,almdynt almnwrh,almdynt almnwrt,ma di nah,mai de na,matina,mdynh
    Yaoundé;CM;;Africa/Douala;giaounte,jande,jaunde,jaundeh,jaundeo,yao,yaunde,yawunde,iaunde,ya wen de,yavunte,yawndy,yaxunde,yaywndh,ye wen de
    Batam;ID;;Asia/Jakarta;bth,kota batam,kutha batam,ba dan dao,bata m,batam seom,batama,batamu dao,batm
    Qinzhou;CN;;Asia/Shanghai;cchin-cou,chinchow,ginhcouh,kham chau,khim-chiu-chhi,khim-chu-su,king-ciu,yamchow,yamhsien,chinjeou si,chnzhww,kynzhw,qin zhou,qin zhou shi
    Luohe;CN;;Asia/Shanghai;lo-he,lo-ho,lo-ho-chai,lo-ho-shih,lokheh,lui-ho-chhi,luo-che,luokhe,tak-o,thap ha,luo he,luo he shi,lwhy,lwoheo si,raku he shi
    Xiangyang;CN;;Asia/Shanghai;fancheng,fancheng zhen,hsiang-fan,hsiang-yang,hsiang-yang-hsien,hsziangjang,siang-jang,siangfan,siangyang,siangyang-hsien,sjangjang,sjanujan,tuong duong,xfn,xiangfan,xiangfan shi,xiangyang shi,xiangyangfu,fan cheng,fan cheng zhen,syang-yangsi,xiang fan,xiang fan shi,xiang yang,xiang yang fu,xiang yang shi
    Yangjiang;CN;;Asia/Shanghai;duong giang,iong-gong,iong-kang-chhi,janczjan,jang-tiang,jiangcheng,liang-yang,yang-chiang,yang-chiang-hsien,yeungkong,yeungkong-hsien,yong-kong-su,yang jiang,yang jiang shi,yang jyang,yangjang si,yangzhyang,yngjyang
    Yixing;CN;;Asia/Shanghai;i-hsing,i-hsing-hsien,ihing,isin,yicheng,yicheng jiedao,yixing shi,yi cheng,yi cheng jie dao,yi xing shi
    Pimpri;IN;;Asia/Kolkata;pimpari,pimpiri,pmpry
    Da Nang;VN;;Asia/Ho_Chi_Minh;dad,danan,danang,gja nang,thanh thai phien,tourane,turan,da nam,da nanga,da nanj,xian gang
    Amman;JO;;Asia/Amman;amm,ama,aman,amanas,amani,amano,amans,ammana,ammon,philadelphia,rabbah,rabbath ammon,amana,an man,anman,xam man,yamman
    Budta;PH;;Asia/Manila;
    Belgrade;RS;;Europe/Belgrade;beg,belehrad,belgrad,belgrada,belgradas,belgrado,belgradu,belgrau,belgrað,beligradi,belogradum,belohrod,belqrad,beograd,beogradi,beogrado,bjalgrad,bełohrod,nandorfehervar,singidunum,be-ogeuladeu,bei er ge lai de,belagreda,belgradi,beogurado,blghrad,blgrd,pelkiret
    Biên Hòa;VN;;Asia/Ho_Chi_Minh;ben khoa,bia hoa,bien hoa city,bienhoa,biyena hoya,biyeni howa,byan hwa
    Kananga;CD;;Africa/Lubumbashi;kga,kanaga,kanange,lulua,luluabourg,luluaburg,ka nan jia,kanang-ga,kanangha,kananiga,knanga,knanja
    Qingpu;CN;;Asia/Shanghai;cinpu,tsingpi hsien,tsingpu,tsingpu hsien,qing pu
    Montevideo;UY;;America/Montevideo;ciudad de montevideo,mvd,mantehvideha,montebideo,montevidejas,montevideu,montevidiejos,muntivideu,muntividew,muy fiel y reconquistadora ciudad de san felipe y santiago de montevideo,urbs montis videi,meantevidiyea,meng de wei de ya,meng te wei duo,montebide-o,montevidiyo,montevitiyo,mwntfydw,mwnth wydyw,mwntybydyw,mxn te wi de xo
    Xuchang;CN;;Asia/Shanghai;hsu-chou,hsuchow,jiangguanchi,sjujchan,syuychan,jiang guan chi,xu chang shi
    Kalyān;IN;;Asia/Kolkata;
    Zigong;CN;;Asia/Shanghai;c-kung,ceu-gong,chu-kong-chhi,cigung,czygun,dzigongas,dzugun,tu cong,tzekung,tzeliuching,tzeliutsing,tzu-kung,tzu-kung-shih,tzu-liu-ching,tzuliutsing,zkl,jjeugung si,zi gong,zi gong shi,zygang,zygwng,zyjwnj
    Nizhniy Novgorod;RU;;Europe/Moscow;goj,gorkey,gorki,gorkii,gorkij,gorky,nijni novgorod,nijnii novgorod,nischni nowgorod,nishni-nowgorod,nishnii nowgorod,nishnij nowgorod,nizhni novgorod,nizhni novqorod,nizhnii novgorod,nizhnij novgorod,nizhny novgorod,nizjnij novgorod,nizni novgorod,niznij nowgorod,nyizsnyij novgorod,nijhani nobhagoroda,nijhani novagoroda,nizani novagoroda,nyjny nwfghwrwd,nyzhny nwwgwrd
    Jepara;ID;;Asia/Jakarta;djapara,djepara,dzhepara,japara,yapara,jybara
    Maputo;MZ;;Africa/Maputo;can pfumo,kapfumo,lourenco marques,mpm,mabuto,mabutu,mapouto,maputu,ma pu to,ma pu tuo,mabwtw,maputto,mapwtw,mpwtw
    Xuzhou;CN;;Asia/Shanghai;pengcheng,sjudzou,sjujchzhou,xuz,shwzhw,swijeou si,xu zhou,xu zhou shi
    Dammam;SA;;Asia/Riyadh;ad dammam,ad-dammam,ad-damman,dmm,daemmam,damam,damamas,damman,ed dammam,ntamam,aldmam,da man,damama,damami,danmamu,dmam,xad dam mam
    Ra’s Bayrūt;LB;;Asia/Beirut;ras-bejrut
    Neijiang;CN;;Asia/Shanghai;lai-kang-chhi,njb,nehjczjan,nei-chiang,nei-chiang-hsien,nei-chiang-shih,neikiang,neikianghsien,nej-tiang,nejgjan,noi giang,noi-geng,nui-kong-su,nayjyang,nei jiang,nei jiang shi,neijang si
    Shiraz;IR;;Asia/Tehran;chimaz,chiraz,syz,schiras,sheroz,shyraz,siraz,siraza,sirazas,sirazo,sjiraz,sziraz,xiraz,chi ras,she la zi,shirazi,shirazu,silajeu
    Heshan;CN;;Asia/Shanghai;heshan qu,i-yang,i-yang-hsien,i-yang-shih,i-yeng,ijan,yiyang,yiyang shi,yiyang-hsien,he shan,he shan qu,yi yang,yi yang shi
    Dombivali;IN;;Asia/Kolkata;dombivli,kalyan-dombivli,dombibali,dong bi fu li,dwmbywly,tompivali
    Kazan;RU;;Europe/Moscow;casanum,caza,kzn,kaasan,kasa,kasan,kazana,kazane,kazani,kazanj,kazano,khuazan,khusan,kuazan,kuzon,qazan,qozon,ka shan,kajan,kajana,kajhana,kha san
    Jining;CN;;Asia/Shanghai;ca-ning,che-leng-chhi,chi-ning,chi-ning-hsien,chi-ning-shih,csining,czinin,dzining,gjining,jng,te ninh,ti-ning,tsi-ning-hsien,tsining,gynyng,ji ning,ji ning shi,jining si,jnyng,jynyng,đining
    Barquisimeto;VE;;America/Caracas;brm,barkisimeta,barkisimetas,barkisimeto,barkizimeto,barquisimetum,barquisimito,ba ji xi mei tuo,baleukisimeto,barakisimeto,barikisimeto,barkysymtw,barkysymytw,barukishimeto,brqysymtw
    Shubrā al Khaymah;EG;;Africa/Cairo;shubra al-khayma,shubra el-kheima,shbra alkhymt
    Putuo;CN;;Asia/Shanghai;pu tuo
    Port-au-Prince;HT;;America/Port-au-Prince;pap,port au prince,port o prens,port o prensas,port-o-prehns,port-o-prens,port-o-prins,porto principe,portoprensa,portoprinco,portus principis,potoprens,puerto principe,ville de port-au-prince,bwrt aw brans,poleutopeulaengseu,porata-o-prainsa,port-o-pirins,porta-a-prinsa,porta-au-prinsa,porta-o-prinsa,porutopuransu,pwrtw prns,pwrtwprns,tai zi gang
    Suwon;KR;;Asia/Seoul;swu,sououon,suigen,suvon,suwon-si,shui yuan shi,suvona,suwoni,suwonsi,suwxn,swwn,swwwn
    Liaocheng;CN;;Asia/Shanghai;liao-ccheng,liaoceng,lieu thanh,lieu-siang,ljaochehn,ljaocheng,tungchangfu,liao cheng,liao cheng shi,lyaocheong si,lyawchyng
    Jinzhong;CN;;Asia/Shanghai;jin zhong shi
    Callao;PE;;America/Lima;el callao,kajao,kalao,kaljao,kallao,kallaw,kalyao,regio de callao,ka ya e,kalaw,kalawo,kayao,kayaw,kayayw,klaw
    Meerut;IN;;Asia/Kolkata;meerut city,merath,meratkh,mirat,miratas,mirut,meluteu,meratha,merato,mi la te,mirarr,mirat nagaram,mirata,miruta,myrwt
    Virār;IN;;Asia/Kolkata;vasai-virar city
    Nowrangapur;IN;;Asia/Kolkata;nabarangapur,nabarangpur,nowrangpur
    Karbala;IQ;;Asia/Baghdad;khb,karbalaa,karbalo,karbila,karmpala,kerbala,kerbela,meshed hussain,meshed hussein,nainawa,qerbelaja,vilojati karbalo,al-ghadiriya,ka er ba la,kaleuballa,karabala,karpala,karubara,krbla,ktrbala
    Changzhi;CN;;Asia/Shanghai;cih,cangdzi,cangi,cchang-c,chanchzhi,chandzhu,chang-chi,changdzi,changzhi shi,diong-de,handian,tiong-ti-chhi,truong tri,changjeu si,changjy,changzhy,lu an,lu an fu,zhang zhi,zhang zhi shi
    Tianshui;CN;;Asia/Shanghai;thq,tian shui,tian shui shi
    Sadr City;IQ;;Asia/Baghdad;madinat-ehs-sadr,sadr,mdynt alsdr
    Yangpu;CN;;Asia/Shanghai;janpu,yang pu
    Mombasa;KE;;Africa/Nairobi;mba,mambasa,mombaaso,mombaca,mombaso,mombassa,mompasa,mvita,meng ba sa,mmbasa,momabaka,monbasa,mwmbasa,mwmbsh
    Mandalay;MM;;Asia/Yangon;mdl,mandalaj,mandalaja,mandalajo,mandalajus,mandalay piirkond,mandale,mandalej,madale,man de lei,mandallei,mandaly,mandare,manidale,mantalai,manth a ley
    Srinagar;IN;;Asia/Kolkata;caspira,sxr,shrinagar,srinagaras,srinagaro,srinankar,srinigar,srynagar,suryanagar,szrinagar,cirinakar,seulinagaleu,shurinagaru,si li na jia,sirinagara,siry nagar,srinagara,srinagaram,srinagari,srinkhr,sry nghr,sry ngr,srynaghar,srynghr,sryngr
    Barranquilla;CO;;America/Bogota;baq,barankila,barankilija,barankilijo,barankilja,barrancas de san nicolas,barrankilya,barranquilha,killa,la arenosa,quilla,ba lan ji ya,ba leng ji ye,balangkiya,bar rang ki ya,barakwyla,baranakiya,baranikila,barankija,barankwla,barankwyla,beranakila,brnqyyh,byarenkvila
    Chelyabinsk;RU;;Asia/Yekaterinburg;cek,celabinsk,celabinska,celaebinsk,celeabinsk,celiabinsc,celiabinsca,celiabinskas,celjabinsk,celjabinsko,celyabinsk,chaljabinsk,chelepi,cheliabinsk,cheljaba,cheljaba osh,cheljabe,cheljabi,cheljabinsk,chilobinsk,cseljabinszk,czelabinsk,tcheliabinsk,tchelyabinsk,tjeljabinsk,tscheljabinsk,tseliampinsk,tseljabinsk,tsjeljabinsk,tsyelyabinsk,txeliabinsk,celiyabinska,celyabinska,che li ya bin si ke,chellyabinseukeu,cheryabinsuku,chlyabnsk,chlyabynsk,chylyabnsk,tshylyabnsk
    Mérida;MX;;America/Merida;ciudad de merida,emerita,mid,merida i yucatan,meryda,mardt,mei li da,melida,mryda  ywkatan,myryda
    Hiroshima;JP;;Asia/Tokyo;chirosima,hij,hiroshima-shi,hiroshimashi,hirosima,hirosimo,hiroszima,hiroxima,hiroxima - guang dao shi,khiroshima,khirosima,canghwad hi roa chi ma,guang dao,guang dao shi,hi ro chi ma,hilosima si,hyrwshyma,hyrwsymh
    Shymkent;KZ;;Asia/Almaty;cit,chimkent,chymken,chymkent,cimkent,schymkent,shimkent,shımkent,simkent,simkenta,simkento,sjimkent,sjymkent,somkent,symkent,symkentas,szymkent,tsjimkent,ximkent,xymkent,chymknd,qi mu ken te,shimkenti,shimukento,shmknt,shmkynt,shymknt,simakata,simakenta,swimkenteu,symqnt,sımkent
    Santiago de los Caballeros;DO;;America/Santo_Domingo;sti,santiago,santiago de los kampagieros,santjago de los kabaljerosas,saintiyago de losa kaibelerosa,sanitiyago de losi kabalerosi,santiagodeloseukabayeloseu,santiyago de lasa kabalerosa,santyaghw dy lws kabalyyrws,santyagw dls kabalyrws,sheng de ya ge
    Weinan;CN;;Asia/Shanghai;oi-nang,ui-lam-chhi,veinan,vejnan,veynan,vi nam,wei-nan-hsien,weinan shi,wej-nan,waynan,wei nan,wei nan shi,weinan si,wyynan
    Ghāziābād;IN;;Asia/Kolkata;gaziabad,gaziabade,gazijabad,ghazibad,hdo,gajhiyabad,gajhiyabada,gajiabadeu,gajiyabada,gajiyabada  uttara pradesa,gasiyabad,gaziyabada,gazuiyabado,ghajiyabad,ghajiyabada,ghaziabadi,ghazy,jia ji a ba de,kaciyapat
    Matola;MZ;;Africa/Maputo;cidade da matola,vila salazar,matora,matwla
    Dhanbad;IN;;Asia/Kolkata;dbd,dhanabad,dhanbaid,dkhanbad,dan abad,danbad,danbado,dhanabada,dnbad
    Arequipa;PE;;America/Lima;aqp,arecipa,arehkipa,arekip,arekipa,arekipo,arikipa,ariqipa,a lei ji pa,alekipa,arekkippa,arekvipa,arkypa,arykyba,arykypa,xareki pa
    Hong Kong Island;HK;;Asia/Hong_Kong;hong kong,ostrov gonkong,xianggangdao,xiang gang dao
    Fes;MA;;Africa/Casablanca;fez,fas,fezu,phesa
    Gustavo Adolfo Madero;MX;;America/Mexico_City;guadalupe,guadalupe hidalgo,villa madero,villa de guadalupe,villa de guadalupe hidalgo
    Nouakchott;MR;;Africa/Nouakchott;nkc,naevakjut,nawakshot,nawakszut,nouakchat,nouakchot,nouaksot,nouaxot,nuakchot,nuakshot,nuaksjott,nuaksot,nuaksota,nuaksotas,nuaksoto,nuaksott,nuakxot,nwaqcut,navakjut,huo suo,navakasuta,nu wa ke xiao te,nuagsyoteu,nuakushotto,nuvakcut,nwakshwt
    Jiaxing;CN;;Asia/Shanghai;chia-hsing,chia-hsing-hsien,chiahsing-fu,czjasin,dziasingas,dzjasin,ga-hing,gia hung,jxs,ka-heng-chhi,ka-shing-fu,kashing,kashing-hsien,tia-sing,jasing si,jia xing,jia xing shi,jyashng,jyshang
    Aurangabad;IN;;Asia/Kolkata;aurangabad - aurangabada,aurangabadas,aurangabado,chhatrapati sambhaji nagar,chhatrapati sambhajinagar,ixu,aurangabada,awrng abad,awrnk abad,chatrapati sambhajinagara
    Zhongwei;CN;;Asia/Shanghai;chung-wei,chung-wei-hsien,chzhunvehj,chzhunvey,cung-wej,dung-oi,tiong-oe-chhi,trung ve,zhy,zhongwei shi,jung-wei si,zhong wei,zhong wei shi,zhwngwyy
    Omsk;RU;;Asia/Omsk;oms,omby,omium,omsc,omska,omskas,omsko,omszk,omva,amsk,awmsk,e mu si ke,omasaka,omaska,omseukeu,omusuku,xxm skh
    Pikine;SN;;Africa/Dakar;pikin,pi jin
    Pekanbaru;ID;;Asia/Jakarta;kota pekanbaru,kutha pekanbaru,pku,pakanbahru,pakanbaroe,pakanbaru,pekanbaroe,bei gan ba lu,pekanbalu,pkanbarw,pukanbaru,pykanbarw
    Panjin;CN;;Asia/Shanghai;pan jin shi
    Prague;CZ;;Europe/Prague;prg,praag,prag,praga,pragae,prago,praha,bragh,bu la ge,peulaha,prak,puraha
    Varanasi;IN;;Asia/Kolkata;banaras,banares,benares,kashi,kasi,vns,varanasio,varanasis,varanassi,waranasi,balanasi,baranasi,bnars,faranasy,pha ran si,varanaci,wa la na xi,waranashi,waranasy,waransy
    Jiujiang;CN;;Asia/Shanghai;chiu-chiang,chiu-chiang-hsien,chiu-chiang-shih,ciuciang,cuu giang,czjuczjan,dzjudzjan,jiu,kiukiang,kiukiang-hsien,te-hua,tiou-tiang,jiu jiang,jiu jiang shi,jujang si
    Samara;RU;;Europe/Samara;kuf,kuibyschew,kuibyshev,kujbyshev,kuybyshev,samar,samar khot,samar osh,samarae,samare,samarga,samaro,szamara,sa ma la,sa ma ra,samala,smara,smara  rws,smrh
    Aba;NG;;Africa/Lagos;aba i nigeria,qax,a ba,aba  abya
    Amritsar;IN;;Asia/Kolkata;atq,amricar,amritsara,amritsaras,amritszar,amrytsar,a mu li ze,aamritsar,ambrsr,amirtacaras,amlichaleu,amritasara,amrtasara,amrtasarah,amrtsr,amuritosaru,xmvt sra,yamrytsar
    Birmingham;GB;;Europe/London;bhx,birmingam,birmingamas,birmingem,birmingema,birminghamia,birminghamo,birminghem,brum,mpermincham,bamingamu,barmingahama,barmingahema,barmingham,barminghama,beoming-eom,birmingemi,bo ming han,bo ming han shi,brmngm,brmynghham,byrmngam,parminkam
    Copenhagen;DK;;Europe/Copenhagen;cph,cobanhavan,copenaga,copenaghen,copenaguen,copenhaga,copenhague,copenhaguen,hafnia,kapehngagen,kaupmannahoefn,kaupmannahofn,keypmannahavn,kjobenhavn,kjopenhamn,kjøpenhamn,kobenhamman,kobenhaven,kobenhavn,kodan,koebenhavn,koeoepenhamina,koepenhamn,kopenage,kopenchage,kopengagen,kopenhaagen,kopenhag,kopenhaga,kopenhage,kopenhagen,kopenhagena,kopenhago,kopenkhagen,koppenhaga,kopenhamn,koopenhamina,københavn,københamman,ge ben ha gen,khopenheken,kopanahagana,kopenahagena,kopenahegena,kwbnhaghn,kwpnhgn,qwpnhgn
    Sofia;BG;;Europe/Sofia;sof,safija,serdica,sofi,sofiae,sofie,sofii,sofij,sofija,sofija osh,sofijo,sofio,sofiya,sofja,sofya,soifia,sophia,sredets,suofeje,szofia,ulpia serdica,cohviya,saphiya,seaphiya,sofeiy,sophiya,sopia,suo fei ya,swfya,swfyh,swpyh
    Anyang;CN;;Asia/Shanghai;ayn,ahn yang,an duong,an-jang,an-yang-hsien,anjan,anjang,anjangas,chang-te,changte-fu,changteh,changten,dengtalu,zhangde,an yang shi,an-yang si,anyangh,deng ta lu
    Yerevan;AM;;Asia/Yerevan;ayrivan,ayrivan  erivan  erevan  ereun  erivan  iravan  irvan  revan  rivan,djerevan,evn,eireavan,ereban,erebuni,erehvan,ereun,erevan,erevan osh,erevana,erevano,erevanum,erewan,erivan,eriwan,eruandawan,ervandavan,erywan,gierevan,ierevan,iravan,jerevan,jerevanas,jerevani,jerewan,jerjewan,revan,siro mayraqaxaq yerevan,yervandavan,yiriwan,ayrwan,erevani,iyerebhana,shhr ayrwan,ye li wen,yeleban,yeravana pranta,yere wan,yerevana,yerevhana,yryfan,yrywan
    Luohu District;CN;;Asia/Shanghai;rajon luokhu
    Vijayawada;IN;;Asia/Kolkata;bejawada,bezawada,bezwada,vga,vidzajavada,vidzhajavada,vidzsajavada,vijajauada,vijayavada,widzajawada,bejavada,bijayabada,bijayarada,bijayawada,bijayawara,fjayawada,fyjayawada,vicayavata,vijaiavada,vijaivara,vijayavara,vijayavata,vuijayawada,wei jie ya wa da,wjyawada,wyjyawada
    Fengxiang;CN;;Asia/Shanghai;fehnsjan,fengsien,feng xian,feng xian qu
    Bijie;CN;;Asia/Shanghai;bfj,bek-ciek,bicze,pi-tie,pit-chiat-chhi,prefecture de bijie,tat tiet,bi jie,bi jie shi,bije si,byjay,byjyy
    Monterrey;MX;;America/Monterrey;mty,mantehrehj,mons regis,monterej,monterejo,monterejus,monterey,monterrei,monterrej,monterreja,monterrey city,monterrey i nuevo leon,tlahtoantepec,mamtere,mantere,meng te lei,monitere,montelei,monterei,monteri,mwntry,mwntryy,mwntyry,mxn te rrey
    Kigali;RW;;Africa/Kigali;kgl,kigale,kigalis,kigalo,kigaly,kinkali,kiqali,ji jia li,khikali,kigalli,kigari,kikali,kygaly,kyghaly
    Rostov-on-Don;RU;;Europe/Moscow;don umbalne rostov,dondaguy rostov,dondagy rostov,dondokhi rostov,doni rostov,donyn rostov,rov,rastou-na-done,rostof aan die don,rostof epi tou nton,rostov,rostov don,rostov donal,rostov doni aeaeres,rostov doni aares,rostov aan de don,rostov de don,rostov del don,rostov do don,rostov na don,rostov na donu,rostov nad donom,rostov sopra-u-donu,rostov sul don,rostov tren song gjong,rostov tren song đong,rostov ved don,rostov-don,rostov-donyl,rostov-tan-cinchi,rostov-an-don,rostov-ar-ddon,rostov-na-donu,rostov-pe-don,rostov-sur-le-don,rostova pie donas,rostovas prie dono,rostovia ad tanaim,rostow,rostow am don,rostow na donu,rostow nad donem,rostow nad donom,rosztov-na-donu,tyndagy rostov,dun he pan luo si tuo fu,loseutopeunadonu,rastov-an-dan,rosatova-na-donu,rositovi-na-donu,rostabha-na-donu,rostova dona,rostova-nasa-donu,rwstwf-na-dwnw,rwstww na danw
    Zhuzhou;CN;;Asia/Shanghai;chu chau,chu-chiu-chhi,chu-chou,chu-chou-shih,chu-chu-su,chuchow,chzhuchzhou,cu-cou,cyu cou,dhu,dzhudzhou,dzudzou,dzudzov,gugou,jianning,tu-ciu,zhutsjou,zhuzhou shi,jujeou si,zhanzhw,zhu zhou,zhu zhou shi,zhwzhww
    Rui’an;CN;;Asia/Shanghai;jui-an,jui-an-hsien,rui an
    Malingao;PH;;Asia/Manila;
    Touba;SN;;Africa/Dakar;tub,tuba,tuubaa,tu ba
    Ufa;RU;;Asia/Yekaterinburg;ephu,oefa,oufa,ouffa,owfa,uffa,upo,awfa,upa,wu fa
    Ranchi;IN;;Asia/Kolkata;ixr,ranci,rancis,rancsi,lan qi,lanchi,raci,ramci,ranchy,ranci jilla,ranshy
    Zoucheng;CN;;Asia/Shanghai;chou-hsien,czouchehn,czouchen,trau thanh,tsou,tsou-hsien,tsowhsien,zouxian,jjeoucheong si,zou cheng shi
    Shangrao;CN;;Asia/Shanghai;kuanghsin,kwangsin,sqd,sang-zao,shang-jao,shang-jao-hsien,shang-jao-shih,shangrao shi,shangzhao,shanzhao,siong-jiau-chhi,siong-ngieu,sjangrao,song-ngieu-su,thuong nhieu,xuri,sanglao si,shang rao,shang rao shi,shangraw
    Lilongwe;MW;;Africa/Blantyre;llw,lilonguee,lilongve,lilongveh,lilongvo,lilongue,lilonhue,lilonqve,li lang wei,li long gui,li lxng we,lilamgve,lilangave,lillong-gwe,lilonve,lylwnghwy,lylwngwh,lylwngwwh,rironguue
    Huaibei;CN;;Asia/Shanghai;chuaj-pej,hoai bac,hoai-pak-chhi,hsu-kou,huai-baek,huai-pei,huai-pei-shih,huaibejus,huajbej,huaybey,khuajbehj,khuajbej,sui-hsi-shih,huai bei,huai bei shi,hwaibei si,hwayby
    Maiduguri;NG;;Africa/Lagos;miu,maidiguri,maidugari,maiduguris,majduguri,mai du gu li,maidouguri,maiduguli,maydwghwry,maydwgwrw,maydwgwry,maydwjwry,mayiduguri,mayydwgry,mydghry,mydwgwry
    Xuhui;CN;;Asia/Shanghai;hsu-chia-hui,hsu-chia-hui-chen,hsu-hui,siccawei,sukhuj,xu hui
    Meishan;CN;;Asia/Shanghai;bi-san-chhi,mei-chou,mei-shan-hsien,meichow,mej-san,mi son,mi-sang,mayshan,mei shan,mei shan shi,meisan si,myyshan
    Mwanza;TZ;;Africa/Dar_es_Salaam;mwz,muansa,muanza,muvanzo,mvanza,mwamza,mwansa,meuwanja,moyanaja,mu wan zha,muwanza,mvanja
    Wuchang;CN;;Asia/Shanghai;uchan,wuchang fu
    Ulsan;KR;;Asia/Seoul;usn,ulsan-si,ulsano,urusan,alsan,alzan,awlsan,ulasana,ulsangwang-yeogsi,ulsansi,wei shan,wei shan guang yu shi
    Sendai;JP;;Asia/Tokyo;sdj,sendai-shi,sendaishi,sendaj,xian tai,xian tai shi
    Krasnoyarsk;RU;;Asia/Krasnoyarsk;kja,krasnodor,krasnoiarsk,krasnojar,krasnojarsk,krasnojarsko,krsk,keulaseunoyaleuseukeu,kirasinoyarisiki,krasanoyarasaka,krasanoyarska,krasnoyarska,krasnwyarsk,kurasunoyarusuku
    Fuzhou;CN;;Asia/Shanghai;bu-chiu-chhi,fuz,fu-chou,fu-chou-shih,fu-chow-fu,fu-cou,fuchow,fuchzhou,fuzhou i jiangxi,linchwan,linchwanhsien,phu chau,u-ciu,vu-chu-su,fu zhou,fu zhou shi,fwzhw  jyangshy,fwzhwa,pujeou si
    Bandar Lampung;ID;;Asia/Jakarta;bandar-lampung,bandarlampung,kota bandar lampung,tkg,tanjungkarang,tanjungkarang-telukbetung,telukbetung,ban da nan bang,bandaleulampung,bandaruranpun,bndr lampwng
    Guigang;CN;;Asia/Shanghai;goi-geng,guicheng,guixian,gujgan,gveigangj,kuei,kuei-hsien,kuej-kang,kui-kang-chhi,kui-kong-su,kweihsien,quy cang,gu-igang si,gui gang,gui gang shi,gwygang,gwyygang
    Oslo;NO;;Europe/Oslo;asloa,christiania,kristiania,osl,ohoro,osla,oslas,oslo osh,oslu,ajalo,ao si lu,asalo,aslw,awslw,osalo,oseullo,oslea,osuro,xxslo,ywslw
    Jabalpur;IN;;Asia/Kolkata;dzabalpur,dzabalpuras,dzhabalpur,dzsabalpur,gabalpuro,jlr,jubbulpore,gu ba er pu er,jabalapura,jabalapuram,jabalpuleu,jabarupuru,japalpur,jbl pwr,jblbwr
    Ilorin;NG;;Africa/Lagos;ilr,illorin,ilorinas,iloryn,alwrn,alwryn,aylwryn,illolin,ilorina,irorin,yi luo lin
    Aden;YE;;Asia/Aden;ade,adan,adehn,adem,aden khot,aden shaary,adena,adenas,adeni,adeno,aidin,anten,cadan,adana,edana,xeden,ya ding,ɛaden
    Bogor;ID;;Asia/Jakarta;bogoro,buitenzorg,kota bogor,kutha bogor,bogoleu,bogori,bogoru,bwgwr,bwkwr,mao wu
    Ciudad Nezahualcoyotl;MX;;America/Mexico_City;ciudad netzahualcoyotl,ciudad neza,nesahualkojotlis,netzahualcoyotl,neza,nezahualcoyotl,nezahualkojotlo,rancheria netzahualcoyotl
    Hengyang;CN;;Asia/Shanghai;cheng-jang,fen-yong-su,hny,hanh duong,henan,henchow,heng-chou,heng-iong,heng-iong-chhi,heng-nan,heng-nan-hsien,heng-yang-shih,hengchow,hengchowfu,hengjang,hengjangas,hengyang-hsien,khehnujan,khengjang,khunjan,xengyang shehiri,heng yang,heng yang shi,heong-yang si,hngyang
    Prayagraj;IN;;Asia/Kolkata;alahabadas,alla abba habab,allahabad,allahabad - ilahabada,allakhabad,ixd,ilahabad,prayag,alakapat,an la a ba de,arahabado,elahabada,ilahabada,irahabado
    Trujillo;PE;;America/Lima;tru,troxillo,truchiljas,truhillu,trukhijo,trukhiljo,trukhillo,turgalium,te lu xi e,teuluhiyo,tiruhiyo,toruhiryo,trujilo,trwhyw,trwkhyw,trwkhyw  byrw
    Visakhapatnam;IN;;Asia/Kolkata;vtz,vaisakhapattanam,visak,visakha,visakhapatnamas,vishakapatnam,vishakhapatanam,vishakhapatnam,vishakkhapatnam,vizag,vizag city,vizagapatam,vizagapatnam,bisakhapatana,bisakhapattama,bisyakapateunam,fshakabatnm,fysakhabatnam,fyshakhabatnam,vicakappattinam,visakhapatanama,visakhapattanam,visakhapattanama,vuishakapatonamu,wei sha ka pa te nan,wisakha pat tnam,wshakapatnm,wysakapatnam
    Goyang-si;KR;;Asia/Seoul;goyang,goyang city,kojan,kojango,qyk,goyangsi
    Yulin;CN;;Asia/Shanghai;giok-lim-chhi,jue-lin,ju-lin,ngiuk-lim-su,ngoc lam,nguk-ling,watlam,watlam-hsien,ylx,yo-ling,yoglinz,yu-lin-chen,yu-lin-hsien,wilin si,yu lin,yu lin shi,ywlayn,ywln,ywln  gwangshy
    Jodhpur;IN;;Asia/Kolkata;codpur,dzhodkhpur,dzodhpur,dzodhpura,dzodhpuras,dzodpur,dzsodhpur,godhpur,jdh,jodhpur city,tzontchpour,cotpur,gwdpwr,jiao te bu er,jodeupuleu,jodhapura,jodhapuram,jodopuru,jwdapwr,jwdbwr,jwdpwr,yodapura,yodhapura
    Gwalior;IN;;Asia/Kolkata;gwl,gvalijar,gvalijor,gvalior,nkvalior,gua liao er,gvaliyara
    Jingzhou;CN;;Asia/Shanghai;chiang-ling,chiang-ling-hsien,ching-chou,chingchou-fu,czinchzhou,dzindzhou,ging-ciu,jiangling,jingtsjou,keng-chiu-chhi,kiangling,kiangling-hsien,kingchow,kingchowfu,kingling,kinh chau,shs,ting-cou,jing zhou,jing zhou shi,jingjeou si,jngzhww,jyangzhw
    Gqeberha;ZA;;Africa/Johannesburg;ibhayi,plz,port elisabeth,port elizabet,port elizabetas,port elizabeth,port elizampeth,port-ehlizabet,port-elizabet,portelizabeta,porto elizabeth,portus elisabethae,puerto elizabeth,bwrt alyzabyth,die baai,phxrt xe li sabeth,porta elijhabetha,porta elizabetha,poteuellijabeseu,pwrt alyzabt,yi li sha bai gang
    Voronezh;RU;;Europe/Moscow;voz,voronej,voronejo,voronez,voroneza,voronezas,voronezj,voronjez,woronesch,woronesh,woronez,bolonesi,vuoroneji
    Xinxiang;CN;;Asia/Shanghai;hsin-hsiang,hsin-hsiang-hsien,hsin-hsiang-shih,hsinghsiang,nangandao,singsieng,sinsiang-hsien,nan gan dao,xin xiang shi
    Yichun;CN;;Asia/Shanghai;gi-chhun-chhi,i-cchun,nghi xuan,ngi-chung,ni-chhun-su,yic,yichun shi,yichun i jiangxi,yuan-chou,yuanchow,yuen-chow-fu,ichun si,ychan,yi chun,yi chun shi,yyshwn  jyangshy
    Sokoto;NG;;Africa/Lagos;sko,socoto,sokotas,sokoto stad,sokweto,suo ke tuo,swkwtw
    Jos;NG;;Africa/Lagos;cos,dzhos,dzos,jas,jasa,josa,joseu,josi,josu,jws,jws  nayjyrya,qiao si
    Tangier;MA;;Africa/Casablanca;tng,tanca,tanger,tangeri,tangero,tangiers,tanjer,tanzha,tanzher,tingis,tan ji ya,tanijeri,tanje,tanjiyara,tnjh,tnjt
    Xianyang;CN;;Asia/Shanghai;ham duong,ham-iong-chhi,hang-iong,hsien-yang,hsien-yang-hsien,hsien-yang-shih,hszienjang,sianjangas,sien-jang,sienjan,sienyanghsien,sjanjang,sjanjango,syanyan,xianyang shi,seiy n hyang,shyanyang,syen-yang si,xian yang,xian yang shi
    Mexicali;MX;;America/Tijuana;mxl,mekhikali,meksikali,meksikalis,mexicali i baja california,mexicalo,mexihcali,mexikali,maikasikali,me khi kali,megsikalli,mehikari,mekisikali,mkhykaly,mksykaly,mo xi ka li,mqsyqly,myksykaly
    Pointe-Noire;CG;;Africa/Brazzaville;pnr,puehnt-nuar,puent nuaras,bwant nwar,powantonowaru,poyenta-noyara,puaengteunualeu,pwant nwar
    Maceió;BR;;America/Maceio;mcz,macayo,macejo,macelo,masejas,masejo,maseyo,ma sai yue,ma se xo,masayw,maseio,masyw,masyyw,msyw
    Campinas;BR;;America/Sao_Paulo;cpq,campinas e regiao,conceicao de campinas,kampinas,kampinasas,kampino,regiao de campinas,kamapinasa,kambynas,kampinaseu,kan pi na si,kanpinasu,kmpynas
    Sanya;CN;;Asia/Shanghai;syx,sam-a-chhi,sama,samah,san-ah,san-ja,san-ya-chen,san-ya-chiang,san-ya-chiang-shih,sang-a,sanj,senya shehiri,tam a,ya xian,ya-hsien,yai-hsien,yehsien,san ya,san ya shi,ssan-ya si
    Rangpur;BD;;Asia/Dhaka;kotwali,mosque rangpur,rau,rangpur city,rangpuras,rongpur,lang bu er shi,langpuleu,ragapura,rampura,rangapura,ranjbwr,ranpuru,rngpwr
    Kirkuk;IQ;;Asia/Baghdad;kik,karkh slukh,karkuk,kerkouk,kerkuek,kerkuk,kirkoek,kirkouk,kirkukas,ji er ku ke,khir khuk,kileukukeu,kirukuku,krk slwk,krkwk,kyrkwk
    Ashgabat;TM;;Asia/Ashgabat;asb,achgabat,achkhabad,aschabad,aschabadas,aschchabad,aschgabat,asgabat,asgabata,asgabate,asgabato,ashabad,ashabat,ashgabad,ashkabad,ashkhabad,ashkhabad osh,ashqabad,ashxabad,ashxobod,asjabad,asjchabad,asjchabat,asjkhabad,askabad,askabat,askhabad,asnkampat,asqabad,asxabad,aszchabad,giashkuabad,poltoratsk,a shen ha ba de,acukapat,asagabata,asakhabada,asgabad,asgabada,ashigabato,ashk abad,ashkhabadi,asigabateu,asqabada,asyuhabateu,xa chka bat,yashkhabad
    Shaoguan;CN;;Asia/Shanghai;chao-kuan,hsc,kakong,kiukianghsien,kukiang,kukong,kukong-hsien,sao-kuan,saoguan,seu-koan-su,shao-chou,shao-kuan,shaokwan,shiuchow,shiukuan,siau-koan-chhi,sieu-guang,thieu quan,saogwan si,shao guan,shao guan shi,shawgwan
    Howrah;IN;;Asia/Kolkata;haora,haura,hawrah,khaora
    Raipur;IN;;Asia/Kolkata;rpr,raipura,raipuras,rajpur,rajpuro,rayapura,raypur,lai bu er,laipuleu,raipuru,ray pwr,raybwr,rayppur
    Changwon;KR;;Asia/Seoul;cangvonas,cangvono,cchangwon,changuon,chanvon,chkhangvon,chkhanvon,cshangvon,sangwon,shogen,camoyana,canga vona,cangvona,chang wwn,chang yuan,chang yuan shi,chang-wonsi,changwn,changwwn,tshanghwwn,zngwwn
    Longyan;CN;;Asia/Shanghai;lcx,leng-na-chhi,liung-ngam-su,long nham,longyan shi,longyen shehiri,lung-jen,lung-ngang,lung-yen,lung-yen-hsien,lungyenchow,langyan,long yan,long yan shi,lung-yen si,lwnghyan,lwngyan
    Köln;DE;;Europe/Berlin;koeln,augusta ubiorum,cgn,cologna,cologne,colonha,colonia,colonia agrippina,colonia agrippinensis,colonia claudia ara agrippinensium,cołogna,culonia,cwlen,keln,kelnas,kelne,kelni,keulen,kiolns,koelle,kolin nad rynem,kolin nad rynom,koloin,kolon,kolonia,kolonjo,kyoln,kolle,lungsod ng cologne,oppidum ubiorum,gu long,kalana,kalon,ke long,kerun,kholoy,kln,klwn,koelleun,kwln,kwlwn,kwlwnya,kyolna,qln,qlwnyt,quluniat
    Dublin;IE;;Europe/Dublin;baile atha cliath,ciuda de dublin,dub,dablin,diblin,difelin,divlyn,doublino,dublin city,dublina,dublinas,dublini,dublino,dublinu,dueblin,dulenn,dulyn,dyflinn,eblana,dabalina,dablina,daburin,dbln,dblyn,deobeullin,dou bai lin,dwblyn,taplin
    Tiruchirappalli;IN;;Asia/Kolkata;trz,tiruccirappalli,tiruccsirapalli,tiruchchinappalli,tiruchchirappalli,tiruchi,tiruchirapali,tiruchirapalli,tirucirapali,trichinapalli,trichinopoli,trichinopoly,trichy,trinchinopoly,di lu ji la pa li,tiluchilapalli,tiruchiraparri,tirucirapalli,tirutchirapparri,tricimalaidurgam,trwchraply,tyrwchyrapaly,tyrwchyraply
    Yongzhou;CN;;Asia/Shanghai;junchzhou,llf,langlin,lingling,yung-chou,yung-chow-fu,yungchow,yong zhou,yong zhou shi,yungjeou si
    Brussels;BE;;Europe/Brussels;an bhruiseil,bru,brasels,breissel,brisel,brisele,briuselis,brjuksel,brueksel,bruessel,bruesszel,bruiseal,bruksel,bruksela,brukseli,brukselo,brusel,brusela,bruselas,bruseles,bruselj,bruselo,brussel,brussele,bruxel,bruxelas,bruxellae,bruxelles,brwsel,bryssel,bryusel,bryxelles,brusszel,citta di bruxelles,city of brussels,kota brusel,beulwisel,bi lu xi,braselasa,braselsa,brassels,briuseli,brwksl,brysl,bu lu sai er,buryusseru
    Zamboanga;PH;;Asia/Manila;burleigh school,ciudad ti zamboanga,dakbayan sa zamboanga,lungsod ng zamboanga,syudad han zamboanga,zam,zamboanga city,zamboanga lakanbalen,samboang-ga,san bao yan,sanboanga
    Ottawa;CA;Ontario;America/Toronto;atava,otava,otavo,otawa,ottaba,ottahua,ottava,ottavae,yow,atawa,atoya,attava,awtawa,wo tai hua,xxttawa
    Huzhou;CN;;Asia/Shanghai;hzc,hu-chou,hu-chou-shih,huchow,huchowfu,huhinghsien,huzhou city,huzhou shi,khuchzhou,wu-hsing,wu-hsing-hsien,wuhing,wuxing,wuxing qu,hu zhou,hu zhou shi,wu xing,wu xing qu
    Xinyi;CN;;Asia/Shanghai;dongzhen,hsin-i,tung-chen,tung-chen-chen,tung-chen-hsu,xin yi
    Volgograd;RU;;Europe/Volgograd;caricin,caricyn,estalingrado,stalingrad,stalingrado,staljingrad,tsaritsyn,vog,valgagrad,volgograda,volgogradas,volgogrado,volgogradum,volnkonkrant,volqoqrad,wolgograd,wołgograd,zarizyn,bolgogeuladeu,fu er jia ge lei,fwlghwghrad,fwljwjrad,volagagarata,volgogradi,volkokirat,vuorugogurado,wlgwgrad,wwlgw grad,wwlgwgrad,wwlgwgrd,wxl kok rad
    Khartoum North;SD;;Africa/Khartoum;bahri,barkhi,jartum norte,khartoum nord,khartum nord,pivnichnij khartum,severni kartum,severnyj khartum,sjeverni kartum,alkhrtwm bhry,bhry
    Edmonton;CA;Alberta;America/Edmonton;edmontona,edmontonas,edmontono,edmundopolis,edmuntun,ehdmantan,ehdmonton,entmonton,yea,admwntn,admwntwn,ai de meng dun,aidamatana,edamantana,edamontana,edeumeonteon,edomonton,etmantan,xe dman tan
    Wuwei;CN;;Asia/Shanghai;liang-chou,liang-chow,liangzhou,uvehj,wu-wei-hsien,wuwei shi,wu wei,wu wei shi
    Jacksonville;US;Florida;America/New_York;ceksonvill,cow creek,cow ford,cowford,dzeksonvil,dzeksonvila,dzeksonvilis,dzhaksnvil,dzhehksanvil,dzhehksonvill,dzheksonvill,gaksonvilo,iacsoniapolis,iacsonvilla,jax,tzaksonvil,wakka pilatka,zhehksonvill,gqswnwwyl,jaegseunbil,jaikasanavila,jaiksanavila,jakcanvil,jakswnfyl,jakusonbiru,jeksanavhila,jeksonvili,jie ke xun wei er,jyakasanabhila,jyaksanabhila,jyksn wyl
    Fort Worth;US;Texas;America/Chicago;arx vorthensis,camp worth,ftw,fort gouorth,fort uehrt,fort uert,fort uurt,fort vort,fort-owert,fort-uehrt,fort-vort,fortverta,fortvortas,fortvorto,ft worth,f xrtweirth,forata varatha,fotowasu,fwrt wwrth,fwrt wwrth  tgzas,phorta oyartha,phorta vartha,poteuwoseu,pwrt wwrt,vort kottai,wo si bao
    Yishui;CN;;Asia/Shanghai;i-shui,i-shui-hsien,ishuj
    Hanzhong;CN;;Asia/Shanghai;chan-cung,hzg,han trung,han-chung,han-chung-fu,han-chung-shih,han-tiong-chhi,hang-dung,hantai,hantai qu,hanzhong shi,nan-cheng,nan-cheng-hsien,han tai,han tai qu,han zhong,han zhong shi,hanjung si
    Hezhou;CN;;Asia/Shanghai;che-cou,fo-chu-su,ha chau,ho-chiu-chhi,ho-ciu,hohcouh,khehchzhou,he zhou,he zhou shi,heojeou si,hyzhw
    Pest;HU;;Europe/Budapest;peshha,pesht,peshta,pest i ungarn,pesta,peste,pesth,pestinum,pestj,pesto,peszt,bsht,pei si,peshuto,pesyuteu
    Kota;IN;;Asia/Kolkata;ktu,kotah,kotah city,ke ta,kotta,kwta,qwth
    Shivaji Nagar;IN;;Asia/Kolkata;shivadzhi-nagar
    Zhu Cheng City;CN;;Asia/Shanghai;chzhuchehn
    Dongying;CN;;Asia/Shanghai;doy,dongying city,dungjing,dunuin,gjong dinh,shengli,shengli jiedao,tung-jing,tung-ying,dong ying,dong ying shi,dung-ing si,sheng li,sheng li jie dao,đong dinh
    Luzhou;CN;;Asia/Shanghai;khehfehj,lzo,lo chau,lo-chiu-chhi,lu-chou,lu-chou-shih,lu-ciu,lu-cou,lu-hsien,luchow,luchzhou,ludzhou,ludzou,lutsjou,lu zhou,lu zhou shi,lujeou si,lwjw,lwzhww
    San Jose;US;California;America/Los_Angeles;iosephopolis,pueblo de alvarado,pueblo de san jose de guadalupe,sjc,san chose,san choze,san jose de alvarado,san jose i california,san khose,san khoze,san xose,san-joseo,san-khaseh,san-khose,san-xose,sanhose,can hoce,sa n jwz,saeneojei,saina hoze,san hwzyh,san ose,sana hose,sana hoze,sena hoje,sheng he xi,sn hwzh,syana hose
    Sholapur;IN;;Asia/Kolkata;sse,solapur,solapura,sollapura,sorapuru
    Marrakesh;MA;;Africa/Casablanca;marakes,marakesh,marakeso,maraksh,marrakech,marrakes,marrakesch,marrakesz,marraqueix,marraquexe,marrokesh,merrakex,morocco city,rak,ma la ke shen,marakesa,marakeshi,marakeshu,mraksh
    Guatemala City;GT;;America/Guatemala;cidade da guatemala,citta del guatemala,ciudad guatemala,ciudad de guatemala,ciutat de guatemala,gua,guate,guatemala,guatemala hiria,guatemala by,guatemala la nueva,guatemala-stadt,guatemala-urbo,guatemala-stad,gvatemala,gvatemalurbo,gwatemala,new guatemala,nueva guatemala,nueva guatemala de la asuncion,pole tes gouatemalas,santiago de guatimala,gua de ma la shi,guatemarashiti,gwatemalla si,gwatemallasiti,kawtemalasiti,mdynt ghwatymala,shhr gwatmala
    Meizhou;CN;;Asia/Shanghai;chia-ying,kaying,mxz,mai chau,mehjchzhou,mei,mei-hsien,meixian,meizhou shi,mej-cou,moi-chiu-su,mui-chiu-chhi,mui-ciu,mawzhwa,mei zhou,mei zhou shi,meijeou si,myyyzhww,myyzhw
    Yueyang;CN;;Asia/Shanghai;juee-jang,juehjan,juejang,jue-jang,ngok-yong-su,nhac duong,yug,yya,yochau,yochow,youchou,youchow,weyang si,yue yang shi
    Laiwu;CN;;Asia/Shanghai;chiu-lai-wu,lai vu,lai-bu-chhi,lai-wu-hsien,laj-wu,laju,lai wu,lai wu shi,laiu si,layww
    Lviv;UA;;Europe/Kyiv;ilbav,ilvov,ilyvo,lwo,lavov,lembaersch,lemberg,lemburg,lembarsch,lemperk,leopoli,leopolis,leopolo,leopołi,leopul,liopuli,liov,ljviv,lvivo,lvov,lvova,lvovas,lwif,lwiw,lwow,lwuw,l wif,lbwb,lfyf,li wo fu,libibeu,libiu,livhiva,liviv,lvovi,lvyv,lwhamywann,lwwf,lwyw,lywyw,rivuiu
    Esenyurt;TR;;Europe/Istanbul;eksinoz,esenjurt,eskiyuz
    Perm;RU;;Asia/Yekaterinburg;molotov,pee,perem,perma,perme,permia,permjo,perym,bi er mu,byrm,parama,parma,peiy rm,peleum,perumi,prm,pyrm
    Zaria;NG;;Africa/Lagos;zar,zarija,zariya,zarja,jalia,zarya,zha li ya
    Kennedy;CO;;America/Bogota;kennedij
    Chiba;JP;;Asia/Tokyo;chiba-shi,chibashi,ciba,qcb,tiba,jiba si,qian ye,qian ye shi,tshyba
    Pingdingshan;CN;;Asia/Shanghai;bing-ding-sang,binh gjinh son,chu-ko-chen,chu-ko-miao,pching-ting-san,peng-teng-san-chhi,pindinshan,pingdingsano,pingdingsjan,tekshi choqqiliq tagh shehiri,ping ding shan,ping ding shan shi,pingdingsan si,pyngdyngshan
    Ciudad Guayana;VE;;America/Caracas;cgu,cidade guaiana,ciudad guiana,ciudat guayana,guayana,guayana city,pzo,san felix de guayana,san tome,san tome de guayana,santo tome de guayana,santo tomo,sijudad gvajana,siudad guajana,sjudad guajan,gui ya na cheng,shiudaguayana,siudad-guaiana,siudadeugwayana
    Sargodha;PK;;Asia/Karachi;sgi,sargoda,sargodkha,sa ge da,saleugoda,saragodha,sarugoda,srgwdha
    Dnipro;UA;;Europe/Kyiv;caterinoslavia,catherinoslav,dnk,dnepr,dnepropetrovsk,dniepr,dniepropetrovskas,dnipropetrovsk,dnipropetrovsko,dnipropetrowsk,dniproslav,dnjepropetrovsk,dnjipro,dnjipropetrovsk,dnyipro,ekaterineslaw,ekaterinoslav,katerinoslav,katerynoslav,novij kodak,novorosiynsk,novyy kodak,ntnipro,sicheslav,sichoslav,d ni por pet rxfskh,daneparo,daneparopaattarotbit,deunipeulopeteulousikeu,dnepropetrovska,dnybrw,dnyprwptrwbsq,dnyprwptrwfsk,dnyprwptrwwsk,donipuro,donipuropetoroushiku,nie bo cheng
    Austin;US;Texas;America/Chicago;aus,austino,austinopolis,montopolis,oscin,ostin,ostina,ostinas,ostins,waterloo,ao si ting,asatina,astin,astina,astyn  tgzas,awstn,ke shi dian,oseutin,osutin,xxstin
    Managua;NI;;America/Managua;mga,managoua,managuae,managva,managvo,manahuac,manankoua,manaqua,manawa,ma na gua,managhwa,managwa,manakaw,manakuva
    Bengbu;CN;;Asia/Shanghai;bfu,bang phu,bangbu,behnbu,benbu,bunbu,pang-fou,pang-fou-shih,pang-po-chhi,pang-pu,paung-buo,peng-pu,bang bu,bang bu shi,beongbu si,bngbw,byngbw
    Salé;MA;;Africa/Casablanca;sala,sali,sallee,sla
    Jerusalem;IL;;Asia/Jerusalem;aelia capitolina,al quds,al-kuds,al-qudis,al-quds,al-qudıs,ariel,baitul maqdis,baitulmuqaddis,bajtul makudis,bayt al-maqdis,bayt al-muqaddas,cherusalem,city of david,colonia aelia capitolina,djeruzalem,el kuds,el quds esh sherif,erusagem,erusalim,geruesalem,gerusalem,gerusalemme,gierusalemme,girusalemmi,herusale,herusalem,hierosolyma,hierousalem,hierusalem,hiruharama,ijerusalem,ia-lo-sak-leng,ia-lo-sat-leng,iarusaileim,iebous,iebus,ierosolyma,ierousalem,ierousalimu,ierusalem,ierusalema,ierusalim,ir david,ir ha-qdoosha,ir ha-qodesh,iyerusalim,jrs,jarusalen,jeriwsalem,jerozale,jerozolema,jerozolima,jerusalemi,jerusalemo,jerusalemu,jerusalen,jerusalim,jeruusalemm,jeruzale,jeruzalem,jeruzaleme,jeruzalim,jeruzsalem,jorsala,jorsalaborg,jorsalir,kouds,kudues,kudus,moria,morias,orcalim,orselim,quddus,qudus,queds,quds,salem,sion,solyma,urselim,urshalim,urusalim,xerusalen,ya-lu-sat-lang,yerusalem,yerusalemi,yerusalemu,yerushalayim,yirushalayim,zion,al-balat,al-quds as-sarif,albla,alqds,alqds alshryf,alquds,aryyyl,auwrshalym,awly alqbltyn,awrsalm,awrshlym,awrshlym alqds,awrslyman,byt almqds,erucalem,erusaremu,haqodes,ierusalimi,jerusalama,jerusalema,jeruselama,lqds,mdynt alqds,mrya,mworiyah,mwryh,salym,shywn,slm,wrshlym,yarusalama,ybws,ye lu sa leng,ye ru sa lem,yebws,yelusallem,yerwsalami,yerwsalayim,yerwselem,yrwshlm,yrwslm,yrwslym,ziywon,zywn
    Chandigarh;IN;;Asia/Kolkata;candigarchas,candigarh,chandigar,chandigarkh,czandigarh,ixc,cadigarha,candhigad,candigadh,candigadha,candigara,candigarha,cantikar,chandigadh,chandigarhi,chandigaru,chang di jia er
    Feicheng;CN;;Asia/Shanghai;fehjchehn,feychen,xincheng
    Cebu City;PH;;Asia/Manila;ceb,cebo,cebu,cebu sehri,cebu shahri,cidade de cebu,city of cebu,ciudad de cebu,dakbayan sa sugbo,garin cebu,jiji la cebu,kota cebu,magaalaa cebu,magaalada cebu,sebu,sebu shakhary,shakhri sebu,mdynt sybw,sebu ketema,sebu sahara,sebu sahira,sebu shi,shhr sbw
    Sanhe;CN;;Asia/Shanghai;san-ho,san-ho-hsien,sunhohsien,san he
    Guli;CN;;Asia/Shanghai;yongkang
    Tiruppur;IN;;Asia/Kolkata;tirupur,di lu pu,tiruppura,tiruppuru,tirupura,tyrwpwr
    Guwahati;IN;;Asia/Kolkata;gau,gauhati,gaukhati,guvahati,guvahatis,guvakhati,gu wa ha ti,guhati,guraahati,guvahatti,guyahati,gwahty,gwaty,jwahaty,kavukatti,kuvahatti,kuvakatti
    Xiangtan;CN;;Asia/Shanghai;hsiang-tan,siang-tchan,siangtan,siangtanhsien,siong-tang,siong-tham-chhi,siong-tham-su,sjangtan,sjantan,tuong gjam,tuong đam,xiangtan shi,shyangtan,syangtan si,xiang tan,xiang tan shi
    Linfen;CN;;Asia/Shanghai;lfq,lam phan,lim-hun-chhi,lin-fen,lin-fen-hsien,linfen shi,ling-hung,pingyang,pingyangfu,saratsi,yaodu qu,lin fen,lin fen shi,linpeon si,lynfn,lynfyn,ping yang,ping yang fu,yao dou qu
    Victoria;HK;;Asia/Hong_Kong;victoria city,viktoria
    Zhenjiang;CN;;Asia/Shanghai;chen-chiang,chen-chiang-hsien,chen-chiang-shih,chenkiang,chinkiang,chinkiang fu,chinking,tantuhsien,zuj,zhenjiang shi,zhen jiang,zhen jiang shi
    Enugu;NG;;Africa/Lagos;enu,ehnugu,enuga,enugwu,ai nu gu,anwghw,anwgw
    Rosario;AR;;America/Argentina/Cordoba;ros,rasarya,rosarijas,rozariyo,urbs rosariensis,losalio,luo sa li ao,luo sha li ao,ro sa ri xo,rojhariyo,rosariyo,rwsaryw,rwsaryw  santa fh
    Sulţānah;SA;;Asia/Riyadh;sultanakh
    Huludao;CN;;Asia/Shanghai;hu-lu-tao,hu-lu-tao-hsien,khuludao,koroto,hu lu dao,hu lu dao shi
    Hubballi;IN;;Asia/Kolkata;hbx,hubli,hubli city,khubli-dkharvad
    Padang;ID;;Asia/Jakarta;kota padang,kuta padang,kutha padang,pdg,padangas,padango,ba dong,badangh,pa dang,padan,padanga,padng  andwnzy
    Kitakyushu;JP;;Asia/Tokyo;kkj,kita-kjushju,kitakiusiu,kitakjushju,kitakjushu,kitakjusju,kitakjusu,kitakyuesue,kitakyusyu,kitakyusu,pak-kiu-chiu-chhi,bei jiu zhou,bei jiu zhou shi,gitakyusyu si,khi ta kiw chu,kytakywshw,kytakywshw  fwkwywka
    Taiz;YE;;Asia/Aden;tai,taaciz,taez,taizi,taizz,taizu
    Setagaya;JP;;Asia/Tokyo;setagaja,setagaya city,shi tian gu,shi tian gu qu
    Kingston;JM;;America/Jamaica;kin,kingstono,jing si dui,kingseuteon,kingusuton,kyngstwn
    Jing’an;CN;;Asia/Shanghai;ching-an,czinan,jing an
    Baoshan;CN;;Asia/Shanghai;bsd,bao son,baoshan shi,bo-sang,pao-san,pao-shan,pao-shan-hsien,po-san-chhi,yungchang,yungchang-fu,bao shan,bao shan shi,baosan si,bawshan  ywnnan,pea san
    Chihuahua;MX;;America/Chihuahua;altepetl chihuahuah,byen chihuahua,cuu,chihuahua city,chihuahua by,chiuaua,chiuauae,chivava,cihuahua,cihuahuo,ciuaua,civava,dakbayan sa chihuahua,tsiouaoua,chiwawa,cihuyahuya,ciwawa,qi wa wa shi,tshywawa,zhi hua hua shi
    Nay Pyi Taw;MM;;Asia/Yangon;kyatpyay,kyetpyay,nyt,naipidau,naypyidaw,naypyitaw,ne pyi daw,nejpjido,nepjido,pyinmana,naepido,nepido
    Eskişehir;TR;;Europe/Istanbul;dorylaeum,esk,ehskishehkhir,ehskishekhir,eski shahr,eski shehir,eski shehr,eski-chehir,eskischehir,eskisechir,eskisechiras,eskiseher,eskisehira,eskisheher,eskishekhir,ai si ji xie xi er,asky shhr,esakisehara,eseukisyehileu,eskishehiri,esukishehiru,sikishehiri
    Mysuru;IN;;Asia/Kolkata;myq,mahisur,maisur,maisuru,majsor,majsur,majszur,mysooru,mysore,mahisura,mai suo er,maicur,maisoleu,maisoru,maisura,mayswr,mhaisura,myswr
    Chengde;CN;;Asia/Shanghai;cde,ccheng-te,cengde,chehndeh,chengteh,je-ho,jehoi,jehol,jo-ho,seng-tek-chhi,sing-daik,thua gjuc,tschongto,cheng de,cheng de shi,cheongdeo si,chngdh
    Salem;IN;;Asia/Kolkata;sxv,selam,szalem,celam,sai lei mu,salema,sallem,salm,selama,seramu
    São Luís;BR;;America/Fortaleza;maranham,maranhao,slz,san luis,san luisas,san-luis,sao louis,sao luis do maranhao,sao luiz,sao luiz de maranhao,sao luiz do maranhao,saun luis,cavo luyicu,san-luisi,sanglu-iseu,saw lwys,saw lwyys,saw lwyz,sayw lwyys  maranhaw,sheng lu yi si
    Seongnam-si;KR;;Asia/Seoul;seongnam,seongnamsi
    Cartagena;CO;;America/Bogota;ctg,caratagena de indias,cartagena das indias,cartagena de indias,cartaxena de indias,carthagene,carthagene des indes,kartachena,kartageno,kartakhena,kartakhena de indijas,ka ta he na,kaleutahena,karatajena,karitahena,kartagyna,kartahena,kartajena,kartajyna,kartakhna,karutahena,qrtajnt  kwlwmbya,qrthnh
    Antipolo;PH;;Asia/Manila;antipolo city
    Columbus;US;Ohio;America/New_York;cmh,columbopolis,columbus i ohio,franklin,franklinton,kalumbus,kolambus,kolompous,kolumbas,kolumbo,kolumbs,kolumbu,kolumbus,kolumbusa,kulumbus,ge lun bu,kalabasa,kalambasa,kholambas,klmbws  awhayw,kolambas,kolambasa,kolampas,kolleombeoseu,koronbasu,kwlmbs,kwlwmbws,qwlwmbws
    Sialkot;PK;;Asia/Karachi;skt,sialkotas,sialkote,sijalkot,sijalkoto,ciyalkot,shiarukoto,sialkoteu,siyalakota,syalkwt  pakstan,xi ya er ke te
    Charlotte;US;North Carolina;America/New_York;clt,carolinum,charlotte i nord-carolina,charlottesburg,charlottesburgh,sarlot,sarlota,sarlote,sarloto,sarlott,sharlt,sharlat,sharlot,sharlott,carlat,charlxtt,saralata,sarlata,sarlet,sharlwt  karwlynay shmaly,sharotto,syalleos,syallos,tsharlwt,xia luo te
    Laibin;CN;;Asia/Shanghai;lai tan,lai-bing,lai-pin,lai-pin-chen,lai-pin-chhi,lai-pin-hsien,laiping,laj-pin,leizbingz,loi-pin-su,lai bin,lai bin shi,laibin si,laybn,laybyn,layybn
    Warri;NG;;Africa/Lagos;bappi,qrw,varri,wa li,wali,wari,wary
    Naples;IT;;Europe/Rome;nap,napels,napoles,napoli,napolo,napols,napoly,nappoli,napul,napule,napuli,napulj,neapel,neapelj,neapol,neapole,neapolis,noapels,napułi,parthenope,na bu lei si,nabwly,napl,napolli,napori,napwly,nepalasa,nepalsa,nepeils,nyplz
    Xiaogan;CN;;Asia/Shanghai;hau-gang,hau-kam-chhi,hieu cam,hsiao-kan,hsiao-kan-hsien,siao-kan,siaokan,siaokanhsien,xjw,shyawgan,syaogan si,xiao gan,xiao gan shi
    Wuchuan;CN;;Asia/Shanghai;hai-lu,mei-lu-shih,mei-mao,meilu,muiluk,wu chuan
    Odesa;UA;;Europe/Kyiv;adehsa,ades,juzhnaja stolica,khadjibey,khadzhibej,kocjubiiv,ods,odesa-mama,odess,odessa,odessa osh,odessae,odesse,odessos,odessus,odessza,odissos,otesa,perlina chornogo morja,pivdenna stolicja,stolica jumora,udessa,zhemchuzhina u morja,ao de sa,awdsa,awdysa
    Campo Grande;BR;;America/Campo_Grande;cgr,campus magnus,kampo grande,kampo grandi,kampu-grande,kampu-grandi,kampu-grandy,ge lan de ying,kaimpo grande,kambw ghrandy,kampugeulanji,kampwgrandh,kang pu krang ci,kyampo grande
    Ziyang;CN;;Asia/Shanghai;czyjan,tszoyan,tzeyang,tzeyang-hsien,tzu-yang,tzu-yang-hsien,yanjiang,yan jiang,zi yang shi
    Bobo-Dioulasso;BF;;Africa/Ouagadougou;boy,bobo dioulasso,bobo diulasas,bobo-diulaco shaary,bobo-diulaso,bobo-diulasso,bobodjulaso,bo bo di wu la suo,bobo-diyolaso,bobodiullaso,bwbw dywlasw,bwbw-dywlasw,bwbwdywlasw
    Bahawalpur;PK;;Asia/Karachi;bhv,bakhavalpura
    Quzhou;CN;;Asia/Shanghai;cchue-cou,chu-chow,chuchowfu,cjujchzhou,cu chau,gu-ciu,juz,ku-chiu-chhi,quxian,chwijeou si,chywzhww,kw zhw,kwjaw,qu zhou,qu zhou shi,cchu-cou
    Blantyre;MW;;Africa/Blantyre;blz,blantair,blantairas,blantajer,blantajr,blantajur,blantire,blantjiro,blantyre-limbe,kapeni,beullaentaieo,bilanitayeri,blamtayara,blantayara,blantayr,blantayr  malawy,blantyyr,blntyyr,blyantayara,bu lan tai er,burantaiya
    Donetsk;UA;;Europe/Kyiv;aleksandrovka,dok,daneck,dinetsk,dinetske,donbas city,donbas-siti,doneck,doneck osh,donecka,doneckas,donecko,donesk,donetk,donetsk i ukraina,donetske,donezk,donieck,donietsk,donjeck,fornaces,gorod milliona roz,hughesovka,iuziv,iuzivka,iuzov,iuzove,iuzovka,jusow,jusowka,juziv,juzivka,juzove,juzovka,kalgorod,kalhorod,kalok,misto miliona troiand,misto milyona troyand,ntonetsk,oleksandrivka,shakhtarska stolytsia,shakhtarska stolytsya,solovianenkove,solovyanenkove,stalin,staline,stalino,yuziv,yuzov,yuzove,yuzovka,yuzovo,deanerrsk,do net skh,donaatit,donecheukeu,donetska,donetsuiku,dun nie ci ke,dwntsk,dwnytsk,dwnzq,tonetsk
    Abū Ghurayb;IQ;;Asia/Baghdad;abou ghraib,abu ghraib,abu ghraib - abw ghryb,abu ghraib farms,abu ghuraib,abu-grejb,abw ghryb
    Qom;IR;;Asia/Tehran;dakbayan sa qom,ghom,goyman,homo,kom,kum,kum shaary,kumas,qum,gomu,koma,ku mu,kuvom,qwm
    Bishkek;KG;;Asia/Bishkek;bichkek,biscecum,bischkek,bishkek osh,bisjkek,biskek,biskeka,biskekas,biskeko,bisqeq,bisqueque,biszkek,bixkek,fru,frunze,mpiskek,pishkek,pishpek,bi shen kai ke,bichkhek,bisakeka,bishukeku,biskekk,bisyukekeu,bshkyk,byshkk,byshkyk,bysqq,picukkek
    Krasnodar;RU;;Europe/Moscow;ekaterinodar,krr,krasnodara,krasnotar,novorosyisk,yekaterinodar,ke la si nuo da er,keulaseunodaleu,kirasinodari,krasanodara,krasnwdar,kurasunodaru,qrsnwdr
    Natal;BR;;America/Fortaleza;nat,natalo,natala,nataru,netala
    Pingxiang;CN;;Asia/Shanghai;bing-hiong,binh huong,dingsiang,pxg,pching-siang,pheng-hiong-chhi,phin-hiong-su,pingsiang,pingsiang-hsien,pingsjang,pingxiang shi,pinsjan,ping xiang,ping xiang shi,pingsyang si,pngshyang,pyngshyang
    Malang;ID;;Asia/Jakarta;kabupaten malang,kota malang,kutha malang,mlg,maland,ma lang,malangh,malangi,mallang,malng,maran
    Cancún;MX;;America/Cancun;cun,ciudad cancun,kankun,kankuna,kankunas,gang guan,kan kun,kang kun,kangkun,kankwn,qnqwn
    Indianapolis;US;Indiana;America/Indiana/Indianapolis;ind,indianapoles,indianapoli,indianapolisa,indijanapolis,indiyanapolis,indyjanapalis,andyanabwlys,ayndyanapwlys,indiaenapolliseu,indianaporisu,indiyanapolisa,intiyanapolis,xin deiy næ pho lis,yin di an na bo li si
    Gurugram;IN;;Asia/Kolkata;guragaona,gurgaon,gurgaonas,gurgaono,nkournkaon,gu er gang,gudaganva,guleugaon,guragamo,guragamva,guraganv,guraganva,guragavam,gurugrama,guruguramu,gwrgan,gwrgaw,jwrjawn,khuru khram,kurkavun,qwrqan
    Bhubaneswar;IN;;Asia/Kolkata;bbi,bbsr,bhubaneshwar,bkhubaneshvar,ekamra-kshetra,temple city of india,bhubanesbara,bhuvanesvara,bubaneshuwaru,puvanecuvaram
    El Alto;BO;;America/La_Paz;ai er a er tuo
    Zhoushan;CN;;Asia/Shanghai;dinghai qu,hsn,zhoushan shi,ding hai,ding hai qu,zhou shan,zhou shan shi
    Qiqihar;CN;;Asia/Shanghai;ca-ca-hak-i,chhe-chhe-ha-ngi-su,ciciharas,ciciharo,cicikar,cicikhar,jijihaer,lung-chiang,lung-chiang-hsien,lungkiang,ndg,qiqihaer,qiqihar shi,qiqihar-chhi,te te cap nhi,tsitsihar,zizikar,chichi har,chichiha-eol si,chichiharu,chichiharu shi,chychyhar,qi qi ha er,qi qi ha er shi
    Mulenvos;AO;;Africa/Luanda;
    Sulaymaniyah;IQ;;Asia/Baghdad;as-sulajmanijja,isu,silemani,slemani,solimania,souleimaniye,sueleymaniye,sulaimaniya,sulaimaniyya,sulaymaniyya,suleimania,suleimaniya,suleimaniyah,sulejmanie,sulejmanija,suleymania,suleymaniye,alslymanyt,as-sulaimaniya,as-sulaymaniyyah,slymanyh,swlymnyh
    Marseille;FR;;Europe/Paris;mrs,marseggia,marsegia,marseglia,marseilla,marseilles,marsej,marseja,marsejlo,marsel,marsela,marsele,marselha,marselis,marsella,marsella - marseille,marselye,marsey,marseya,marseyl,marsiella,marsigghia,marsiglia,marsiho,marsilha,marsilia,marsilija,marsilya,marsylia,marsylijo,massalia,massilia,ma sai,maleuseyu,mar se,mar sæy,marcey,marsaiya,marsay,marseli,marsy,marsylya,marsylz,maruseiyu,mrsylya,mrsylyt,mrsyy
    Bhiwandi;IN;;Asia/Kolkata;bhivandi,bhiwndi,bivandi,bkhivandi,biwandi,bywandy,pi wen di
    Soshanguve;ZA;;Africa/Johannesburg;
    Laiyang;CN;;Asia/Shanghai;lai-yang-hsien,lai-yank,lajjan
    Daye;CN;;Asia/Shanghai;dae,ta-ye-li,ta-yeh,ta-yeh-hsien
    Teresina;BR;;America/Fortaleza;poti,the,tehrehzina,terezina,theresina,therezina,vila nova do poti,te lei xi na,te re si na,telejina,terejina,trysyna,trzynh,tyrysyna
    Ankang;CN;;Asia/Shanghai;aka,ankan,hingan,hinganfu,hsing-an,an kang,an kang shi
    Jalandhar;IN;;Asia/Kolkata;calandhar,dzalandar,dzalandhar,dzalandhara,dzalandharas,dzhalandkhar,dzsalandhar,galangar,jullundur,jullundur city,qju,tzalantar,chlan thra,gu lang da er,jaladhara,jalandar,jalandara,jalandhara,jalandhari,jalantar,jallandaleu,jarandaru,jlndr
    Rotterdam;NL;;Europe/Amsterdam;rtm,ratehrdam,roterdam,roterdama,roterdamas,roterdami,roterdamo,roterdan,roterdao,roterntam,roterodamum,rtdm,loteleudam,lu te dan,rattartem,rotaradema,rotterudamu,rtrdam,rwtrdam,rwtrdm,rxt the xr dam
    Langfang;CN;;Asia/Shanghai;anci,lfa,lanfan,lang-fang-chen,lang fang,lang fang shi
    Lhasa;CN;;Asia/Shanghai;lxa,la-sa-shih,lasa,lasao,lassa,lhas,lhasa shi,lhasa-chhi,lhasa-su,lhassa,lhasza,lkhas,lkhasa,lkhasa shaary,lkhasae,lkhase,la sa,la sa shi,laca,lassa si,lhsh,rasa,rasa shi
    Duque de Caxias;BR;;America/Sao_Paulo;caxias,duke de kashijas,duke de kasijasas,duki di kashias,duki di kasias,duki-di-kashias,qdq,duki ci ka cheiy s,dukijikasiaseu,dwky dy kashys  ryw dw zhanyrw,dwq dy kaksyas,ka xi ya si gong jue cheng
    Viana;AO;;Africa/Luanda;
    Jiaozuo;CN;;Asia/Shanghai;chiao-tso,chiao-tso-chen,chiao-tso-shih,chiau-chok-chhi,cieu-cauk,czjaoczo,gjaoguo,tiao-cuo,tieu tac,tsiaotso,tszyaotszochzhen,jaojjwo si,jiao zuo,jiao zuo shi,jyawzww,zhyawzw
    Samarinda;ID;;Asia/Makassar;batoeng panggol,kota samarinda,kuta samarinda,kutha samarinda,sri,samarynda,camarinta,sa ma rin da,samalinda,sha ma lin da
    Benxi;CN;;Asia/Shanghai;bye,ban khe,bensi,bunsi,pen shi,pen-hsi,pen-hsi-shih,pen-si,penki,penkihu,pun-khe-chhi,ben xi,ben xi shi,beonsi si,bnshy,bnsy,bynshy
    Rohini;IN;;Asia/Kolkata;rokhini
    Wanxian;CN;;Asia/Shanghai;gaosuntang,wan,wan-hsien,wan-hsien-shih,wanshien,wan zhou
    Guang’an;CN;;Asia/Shanghai;kuang-an,kuang-an-hsien,kwang-an-hsien,kwangan,kwanganchow,nonghui,guang an shi
    Johor Bahru;MY;;Asia/Kuala_Lumpur;baru,bharu,dzhokhor bakhru,dzhokhor-baru,dzohor baru,dzokhor bakhru,jhb,jahore bahru,johor,johor baharu,johore,johore bahru,johore baru,johore bharu,sin-san-su,johara baharu,joholeubalu,johora baharu,johora baru,johori bahiru,johorubaru,jokur paru,jwhr bhrw,jwhwr bhrw,xin shan,ya hor bah ru
    Arifwala;PK;;Asia/Karachi;arifvala
    Pasig City;PH;;Asia/Manila;pasig
    Cheongju-si;KR;;Asia/Seoul;cjj,cheongju,chkhundzhu,cheongjusi,chywngjw-sy,ciyonagju-si,qing zhou shi,tshywnghjw
    Kanayannur;IN;;Asia/Kolkata;kanajannur
    Tegucigalpa;HN;;America/Tegucigalpa;tgu,tegousigalpa,tegousigoualpa,tegucigalpo,tegucigucigalpa,tegusigalp,tegusigalpa,teguzigalpa,tenkousinkalpa,tequsiqalpa,teuctzincalpan,de gu si jia ba,te gu xi jia er ba,tegushigarupa,tegusigalapa,tekucikalpa,tekusikalpa,tgwsygalpa,tgwsyglph,tyghwsyghalba
    Bucheon-si;KR;;Asia/Seoul;bucheon,puchkhon,bucheonsi
    Thanh Hóa;VN;;Asia/Bangkok;thd,tan khoa,than hoa,tkhan khoa,qing hua shi,tainhoa,tainhoa shi,tan hwa,tanh hwa,tanhoa,tanhuaia,tani howa,thantha hoya
    Turin;IT;;Europe/Rome;augusta taurinorum,julia augusta taurinorum,lungsod ng turino,trn,tori,torin,torino,torinu,tueri,turen,turijn,turim,turina,turinas,turino,turinu,turyn,turi,dou ling,tolino,tu rin,tulin,twryn,twrynw
    Al Ain City;AE;;Asia/Dubai;aan,ainas,al ain,al ajn,al ayn,al ɛayn,al-ain,al-ajn,al-ayin,al-ayn,el ain,el-ajn,ai yin,al-aini,ela ena
    Libreville;GA;;Africa/Libreville;lbv,libarwil,liberopolis,librefille,librevil,librevila,librevilis,librevilo,librvil,libvil,limprebil,limprvil,liuravila,lbrwl,lbrywyl,li be rx wil,li bo wei er,libaravila,libarevile,libeuleubil,librevhila,librevili,lipravil,lybrfyl,lybrwwyl,lybrwyl,riburuvuiru
    Saratov;RU;;Europe/Saratov;isaratov,rtw,saratau,saratof,saratov osh,saratova,saratovas,saratovia,saratovu,saratow,saratu,saratuovs,saretow,sarytau,szaratov,sa la tuo fu,salatopeu,saratabha,saratofu,saratovi,saratwf,srataf
    Ulan Bator;MN;;Asia/Ulaanbaatar;da hueryee,da huryee,da khure,da-kure,orgoo,oulan mpator,oulan-bator,ourga,uln,ula bator,ulaan baatar,ulaan baatar hoto,ulaanbaatar,ulaanbaataro,ulaanbaator,ulaanbaator hota,ulaanbaatur,ulan bator hoto,ulan batoras,ulan batur,ulan-bator,ulan-bator khoto,ulanbatar,ulanbator,uranbatoru,urga,uruga,ułan bator,awlan batwr,ku lun,ulanabatara,ullanbataleu,ullanbatoleu,wu lan ba tuo,xulanbatxr
    Weihai;CN;;Asia/Shanghai;ui-hai,ui-hai-chhi,uy hai,vehjkhaj,veihai,weh,wei-hai-shih,wei-hai-wei,wei-hai-wei-shih,weihai shi,wej-chaj,wei hai,wei hai shi,weihai si,wey hi,wihae,wyhay
    Takeo;KH;;Asia/Phnom_Penh;prasat,takev,takeyo,takyw
    Nova Iguaçu;BR;;America/Sao_Paulo;nova iguassu,nova iguasu,nova-iguasu,nobaiguasu,nobha iguraaku,novha igvasu,xin yi gua su
    Cochabamba;BO;;America/La_Paz;cbb,ciudad cochabamba,kocabamb,kocabamba,kochabamba,kuchawampa,quchapampa,ke qia ban ba,ko cha bam ba,kochabanba,kwchabamba,kwtshabamba,qwzbmbh
    Ahvaz;IR;;Asia/Tehran;awz,ahvaz - ahwaz,ahvaza,ahvazas,ahvazo,ahvoz,ahwas,ahwaz,akhvaz,akhvaz shaary,axvaz,bandar nasiri,bandar-e naser,ehvaz,naseri,nasiri,a wa shi,abajeu,afuvuazu,ahabaja,ahavaza,ahvazi,akvacu,alahwaz,əhvaz
    Vientiane;LA;;Asia/Vientiane;bientian,fanhyiengh,nakhon viangchan,vte,ventjan,ventyan,vianchan,viang chan,viangchan,vien can,vien chang,vienciana,vieng quy,vieng-caen,vieng-chan,vieng-cæn,viengchan,viengtjan,vientane,vientian,vientianas,vientijan,vientjan,vientyan,vijentijan,vjencana,vjentiano,vjentjan,vyantyan,vyentyan,wiang chan,wiangcan,wien tsjan,wientian,wyentyan,bhiyenatiyena,fyyntyan,viyancan,viyen tiyen,vuienchan,vuienchan shi,wan xiang,weiyngcanthn,wyntyan,yong zhen
    São Bernardo do Campo;BR;;America/Sao_Paulo;qsb,sbc,sbcampo,san-bernardo-du-kampu,sao bernardo
    Zhabei;CN;;Asia/Shanghai;cha-pei,zha bei
    Shangyu;CN;;Asia/Shanghai;baiguan,pai-kuan,pai-kuan-chen,pekwan,pokwan,shanujuj,shang yu,shang yu qu,shang yu shi,shang yu xian
    Xinyu;CN;;Asia/Shanghai;hsin-yu,hsin-yu-chen,hsin-yu-hsien,hsin-yu-shih,sin-jue,sin-ju,sin-u-chhi,sin-yi-su,sing-u,sinyu-hsien,tan du,xinyu shi,shynyw,sin-wi si,xin yu,xin yu shi
    Pietermaritzburg;ZA;;Africa/Johannesburg;maritzburg,mokokotlofo,pzb,petromaritzburgum,pietermaricburg,pietermaritsburg,pitehrmarycburg,pitermaricburg,pitermaricburgas,piturmaricburg,bi de ma li ci bao,bytrmarytzbrgh,pi texr ma rits beirk,pitamarittsubagu,pitaramairitsabarga,pitaramaritazabaraga,pitaramaritjhabarga,pitarameritajabarga,piteomalicheubeogeu,pytrmartsbrg,pytrmarytsbrg
    Yibin;CN;;Asia/Shanghai;gi-pin-chhi,hsu-chou,i-pin,i-pin-hsien,i-pin-shih,ibin,jibin,nghi tan,ngi-bing,suchow,suifu,xufu,xuzhou cheng,ybp,yibin shi,ayblyn,ibin si,xu fu,xu zhou cheng,ybyn,yi bin,yi bin shi
    Naucalpan de Juárez;MX;;America/Mexico_City;municipio naucalpan de juarez,naoukalpan,naucalpan,nauhcalpan juarez,naukalpan,naukalpan de khuarez,san bartolo naucalpan,kawkalpan,nao ka er pan,naukarupan,nawkalban dy khwaryz,nawkalpan d khwarz  astadw d mkhykw
    Kampung Baru Subang;MY;;Asia/Kuala_Lumpur;szb,subang
    Bouaké;CI;;Africa/Abidjan;byk,buake,bvake,bwake,baw ke,bu wa kai,buwake,buyake,bwakh,bwaky
    Taicang;CN;;Asia/Shanghai;chengxiang,chengxiang zhen,taicang shi,tajcan,cheng xiang,cheng xiang zhen,tai cang,tai cang shi
    San Francisco;US;California;America/Los_Angeles;franciscopolis,frisco,kapalakiko,khiu-kim-san,lungsod ng san francisco,new albion,sfo,san franciscu,san francisko,san fransisco,san fransiskas,san fransisko,san frantzisko,san phransisko,san-francisko,san-francyska,san-fransisko,sanfrancisko,sao francisco,yerba buena,can pirancisko,jiu jin shan,saenpeulan,saenpeulansiseuko,saina pharansisako,saina phransisko,san f ran si s ko,san fan shi,san fransskw,san fransyskw,sana phransisko,sanfuranshisuko,sena phransisko,sn prnsysqw,syana phransisko
    Sakai;JP;;Asia/Tokyo;sacaia,sacaium,jie,jie shi,sakai si
    Jiaojiang;CN;;Asia/Shanghai;czjaoczjan,hai-men-chen,haimen,jiaojiangcun,jiao jiang cun
    Valencia;ES;;Europe/Madrid;balenzia,pa-lun-si-a,vlc,valantsa,valence,valencia - valencia,valencie,valencija,valencio,valenseje,valensi,valensia,valensii,valensij,valensija,valensiya,valensyaa,valenthia,valentia,valentzia,valenza,vałensia,walencja,walensiye,ba len seiy,ba lun xi ya,ballensia,barenshia,blnsyt,hua lun xi ya,valenciya,valynsya,wa lun xi ya,walnsya,wlnsyh,wylnsya
    Jinshan;CN;;Asia/Shanghai;czinshan,jin shan,jin shan qu
    Chenzhou;CN;;Asia/Shanghai;chenchow,lqp,chen zhou
    João Pessoa;BR;;America/Fortaleza;cidade felipea,fredericia,jpa,joan-pesoo,parahiba,parahyba,paraiba,zhoao pesoa,zhuan-pesoa,zhuan-pessoa,zoan pesoa,zoao pesoa,co xea pes so xa,joanpesoa,juangpesoa,jwaw byswa,jwaw pswa,jwaw pyswa,ruo ang pei suo a,zhwaw pswa  parayyba
    Bukavu;CD;;Africa/Lubumbashi;bky,costermansstad,costermansville,bukabhu,bwkafw,bwkaww
    Kraków;PL;;Europe/Warsaw;carcovia,cracau,cracovia,cracovie,cracow,krk,kraka,krakau,krakiv,krakko,krakobia,krakoo,krakov,krakova,krakovi,krakovia,krakovija,krakovja,krakovo,krakowo,krakuw,krokuva,ke la ke fu,keulakupeu,krako,kraku f,krakupha,krakw,krakwf,kurakufu,qrqwb
    Dandong;CN;;Asia/Shanghai;an-tung-hsien,an-tung-shih,andong,antung,ddg,dandong - dan dong,dandong shi,dandun,dandung,dang-dung,gjan gjong,sha-ho-tzu,tan-tong-chhi,tan-tung,tan-tung-shih,dan dong,dan dong shi,dandung si,dandwng,dandwngh,dandwnj,tan tng,đan đong
    Barcelona;VE;;America/Caracas;bla,barcelono,barselona,varkeloni,ba sai luo na,baleusellona,barasilona,bariselona,barsilona,barslwna  wnzwyla,barslwna  wynyzwyla,baruserona,brshlwnt
    Bangui;CF;;Africa/Bangui;bgf,bangi,bangis,ban ji,bang-gi,bangwyy
    Hermosillo;MX;;America/Hermosillo;ermosijo,ermosilo,hmo,hermosiljas,pitic,ai mo xi yue,armwsyw,armwsyyw swnwra,armwsyyw  swnwra,eleumosiyo,ermosilio,erumoshijo,haramosilo,harmosilo,herimosilo,hyrmwsylw,xer mo si yo
    Bhayandar;IN;;Asia/Kolkata;bhayander,bhayndar,bhayundar,bkhajandar,mira-bhayandar,bhayandr,byandar,payantar
    Culiacán;MX;;America/Mazatlan;cul,colhuahcan rosales,cuilacan,culiacan rosales,culiacana,kuliakan,kulijakan,kuljakanas,kulyakan,ku leiy kan,ku li ya kan,kuliyakana,kuliyakani,kuriakan,kwlyakan,kwlyakn,kwlytakan
    Petaling Jaya;MY;;Asia/Kuala_Lumpur;petaling dzhaja,petaling-dzhaja,ba da ling zai ye,bytalyngh jaya,petalin jeya,peutallingjaya,ptalyng jaya,pytalnyg jaya
    Anqing;CN;;Asia/Shanghai;aqg,an khanh,an-cching,ancin,ancing,ancingas,anking,anqing shi,ganking,huai-ning,huai-ning-hsien,hwaining,hwaining-hsien,nganking,an qing,an qing shi,anching si,ankng
    Oran;DZ;;Africa/Algiers;aran,orn,ora,orana,oranas,orano,ouahran,wahran,waradinne,wehran,olang,orani,vahirana,wa he lan,whran,whran  aljzayr,wlayt whran,xx ran
    Freetown;SL;;Africa/Freetown;fna,frijtaun,fritaun,fritauna,fritaunas,fritauno,fritonn,frytaun,phritaoun,saint george,urbs libera,fri thawn,frytawn,frytwn,fu li dun,furitaun,peulitaun,phritaun,piritavun,zi you shi
    San Pedro Sula;HN;;America/Tegucigalpa;sap,san pedro,san pedro zollan,san-pedra-sula,san-pedro-sula,san bydrw swla,san pe dor su la,sanpedeulosulla,sheng pei de luo su la
    Narela;IN;;Asia/Kolkata;nyrla
    Xingtai;CN;;Asia/Shanghai;heng-tai-chhi,hing-dai,hinh gjai,hsing-tai-shih,hinh đai,setay,shun-te,shunteh,shuntehfu,sing-tchaj,singtai,singtaj,sintaj,xnt,yingtaihsien,kei tai shi,shngtayy,shyngtay,singtai si,xing tai,xing tai shi
    Niigata;JP;;Asia/Tokyo;kij,niahi-niigata,nigita,nigata si,niigatashi,xin xi,xin xi shi
    Muscat;OM;;Asia/Muscat;mct,maeskat,mascat,mascate,maskat,maskata,maskatas,maskate,maskato,masqat,masquat,maszkat,mouskat,muskat,ma si ka te,ma si ke te,masakata,maskarr,masqata,masukatto,msqt,museukateu
    Zarqa;JO;;Asia/Amman;ehz-zarka,kalaat el zerka,qza,zarka,zerka,jaleuka,zaruka,zha er ka
    Çankaya;TR;;Europe/Istanbul;chankaja
    Küçükçekmece;TR;;Europe/Istanbul;kuecuekcekmece,cekmece,kuchuk chekmejeh,kuedzhuekdzhekmedzhe
    Hamamatsu;JP;;Asia/Tokyo;hamamacu,hamamatsu city,hamamatsu-shi,hamamatu,hamamatu-chhi,khamamacu,bang song,bang song shi,bin song shi,ha ma masu,hamamasseu si,hamamatsw,hamamatsw  shyzwywka
    Kolwezi;CD;;Africa/Lubumbashi;kwz,kolvezi
    Vinh;VN;;Asia/Bangkok;vii,vin,vinis,bhinaha,bin,fynh,rong shi,vina,vinha,vinihi,vuin,wiy,wyn,wyn  wytnam,wynh
    Thiruvananthapuram;IN;;Asia/Kolkata;city of lord anantha,trv,tvm,tiruvananantapuram,tiruvanantapuram,tiruvanantapuramas,tkhiruvanantkhapuram,trivandrum,te li fan de lang,thyrwfananthabwram,tilubanantapulam,tirubanantapurama,tiruvanantapurama,tiruvuanantapuramu,tribanadrama,tribendrama,trywandrwm,trywwndrwm
    Zhaotong;CN;;Asia/Shanghai;cao-tchung,chiau-thong-chhi,chieu thong,chzhaotun,cieu-tung,en-an,en-an-hsien,zat,zizipuwu,cea thng,jaotung si,zhao tong,zhao tong shi,zhawtwng
    Hondlon;CN;;Asia/Shanghai;hondlon qu,khundlun
    Panzhihua;CN;;Asia/Shanghai;pzi,pan zhi hua,pan zhi hua shi
    Chuzhou;CN;;Asia/Shanghai;cchu-cou,chuchow,chuchzhou,chudzhou,chudzou,chuju shehiri,chutsjou,chuxian,du-ciu,tru chau,tu-chiu-chhi,chajwa,chu zhou,chu zhou shi,chujeou si,chwzhww,jo zhou shi
    Seattle;US;Washington;America/Los_Angeles;sea,seatl,seatlo,seattlum,siatl,siatul,siehtl,sietl,sietla,sietlas,sijetl,siyaatil,ciyattil,shiatoru,siaeteul,siyatal,siyatala,syatl,xi ya tu
    Port Said;EG;;Africa/Cairo;bor sayit,bursaid,madinet port said,portsaint,psd,port saidas,port-said,porto said,puerto said,sai de gang
    Cúcuta;CO;;America/Bogota;cuc,kukuta,san jose de cucuta,san jose de guacimal,ku ku ta,kwkwta,swswta
    Homs;SY;;Asia/Damascus;choms,emesa,hims,himsa,homsas,homsz,houmousse,huems,hums,humus,khiums,khims,khoms,qhs,h xms,himasa,hms,homasa,homsa,homseu,homsi,homusu,huo mu si,hwms,mdynt hms
    Xuancheng;CN;;Asia/Shanghai;ning-kuo,ningkwo,ningkwofu,suancheng,suancheng-hsien,xuanzhou,xuan cheng shi
    Ibb;YE;;Asia/Aden;ibas,ibbu,ay by,iba,ibba,ibeu,yi bo
    Tasikmalaya;ID;;Asia/Jakarta;kota tasikmalaya,tsy,tasikmalaja,tasikmalaya kutha
    Nampula;MZ;;Africa/Maputo;apl,nampoula,namapula,nambwla,nampulla,nampwla,nan pu la,nanpura
    Bujumbura;BI;;Africa/Bujumbura;bjm,boujoumboura,budzumbura,bujumburo,buyumbura,buzhumbura,buzumbura,mpouzoumpoura,usumbura,bajmbwra,bu cum bur a,bu qiong bu la,bu song bu la,bujubura,bujumabura,bujumbula,bujunbura,bwgwmbwrh,bwjmbwra,bwjwmbra,bwjwmbwra,pucumpura
    Tyumen;RU;;Asia/Yekaterinburg;tjm,temen,tioumen,tiumen,tiumene,tjoemen,tjumen,tjumena,tjumenj,tjumeno,tuemen,tumen,tumenum,tyoumen,tyumeny,chumeni,qiu ming,tiyumeni,tyumana,tyumena,tywmn,tywmyn
    Erzurum;TR;;Europe/Istanbul;anastasiopolis,anastasioupolis,anastasupolis,ard-ar-rum,arzan-ar-rum,arzirum,carana,erz,ehrzorum,ehrzurum,erserum,erzeroum,erzerum,erzirom,erzirum,erzuruma,erzurumas,kalikala,karin,theodosiopolis,theodosioupoli,theodosioupolis,ai er zu lu mu,airazuruma,ard rwm,ardrwm,arzrwm,eleujulum,erajuruma,eruzurumu,erzurumi,xer su rum,ərzurum
    Anshun;CN;;Asia/Shanghai;ava,an thuan,an-shun-hsien,an-shun-shih,an-sun,an-sun-chhi,ang-song,anshunfu,ansunas,an shun,an shun shi,anshwn,ansun si
    Dodoma;TZ;;Africa/Dar_es_Salaam;dod,dadoma,dodom,dodomao,idodoma,ntontoma,do do ma,du du ma,duo duo ma,dwdwma,dwdwmh,totoma
    Rajshahi;BD;;Asia/Dhaka;rjh,radzhshakhi,rampur baolia,rampur bauleah,rampur boalia,rajasahi,rajishahi,rajshahy
    Dera Ismail Khan;PK;;Asia/Karachi;dsk,dera-ismail-khan
    Sorocaba;BR;;America/Sao_Paulo;sod,sorokaba,solokaba,suo luo ka ba
    Wuzhou;CN;;Asia/Shanghai;ng-chu-su,ngo chau,ngo-chiu-chhi,ngouzcouh,ngu-ciu,uchzhou,vudzou,wuz,wu-chou,wu-chou-shih,wu-cou,wuchow,ujeou si,wazhw,wu zhou,wu zhou shi,wwzhww
    Ipoh;MY;;Asia/Kuala_Lumpur;iph,ipo,ipoha,ipohas,ipokh,yi-po-su,aybwh,aypw,aypwh,ippo,xi poh,yi bao
    Qinhuangdao;CN;;Asia/Shanghai;bpe,cchin-chuang-tao,chin-hong-to-chhi,ching wang tao,chinwangtao,chinxuangdaw shehiri,cing-huong-do,cinhuangdao,cinhuangdauo,cinkhuandao,cinkhuangdao,cjinhuandao,shp,tan hoang gjao,chinhwangdao si,kynghwangdaw,qin huang dao,qin huang dao shi,tshnhwanghdaw
    Benghazi;LY;;Africa/Tripoli;ben,baengasi,banghazi,bengasi,bengaze,bengazi,bengazis,bengazy,benghasi,benqazi,berenice,bingazi,binghazi,bangasi,hesperides,vilojati bengazi,ban jia xi,banagazi,ben ka si,benagajhi,beng-gaji,bengaji,bnghazy,pankaci
    Uberlândia;BR;;America/Sao_Paulo;udi,uberlandija,ubeleullanjia,uberlandiya,uberuranjia,wu bei lan di ya,xu ber lang deiy
    Alīgarh;IN;;Asia/Kolkata;aligarkh,hrh,koil,aligara,aligarha
    Shaoyang;CN;;Asia/Shanghai;baoqing,chau-yong-su,pao-king-fu,paoking,paoking-hsien,syg,sao-jang,saojan,shao-yang-hsien,shao-yang-shih,shaojan,shaojang,siau-iong-chhi,sieu-iong,sjaoyang,thieu duong,wgn,saoyang si,shao yang,shao yang shi,shawyang
    Malatya;TR;;Europe/Istanbul;mlx,malateia,malatia,malatija,malatiyah,malatja,meleti,meletiye,melitene,ma la di ya,mallatia,maratiya,mltyh,mltyt
    Winnipeg;CA;Manitoba;America/Winnipeg;
    Ōta;JP;;Asia/Tokyo;
    Andijon;UZ;;Asia/Tashkent;
    Bareilly;IN;;Asia/Kolkata;
    Buraydah;SA;;Asia/Riyadh;
    Hegang;CN;;Asia/Shanghai;
    Morelia;MX;;America/Mexico_City;
    Riga;LV;;Europe/Riga;rix,reiga,rigae,rige,rigg-a,rigo,riia,riigaa,riika,rija,riqa,ryga,li jia,liga,ri ka,rika,rygh,rygha,ryja
    Zhuanghe;CN;;Asia/Shanghai;
    Amsterdam;NL;;Europe/Amsterdam;ams,aemstelredamme,aemsterdam,amestelledamme,amesterda,amesterdam,amesterdao,amistardam,amseutereudam,amstadem,amstardam,amstedam,amstehrdam,amsteladamum,amstelodamum,amstelodhamon,amsterda,amsterdama,amsterdamas,amsterdame,amsterdami,amsterdamo,amsterdams,amsterdamu,amsterdan,amsterntam,amsterodam,amstyerdam,amszterdam,amusitedan,amusuterudamu,damsko,i-amsterdami,mokum,mokum aleph,a mu si te dan,aimstardaima,amasataradama,amastaradama,amastararyama,amseuteleudam,amstardama,amstartam,amstrdam,anstardyam,emstaradyama,xamstexrdam
    Cagayan de Oro;PH;;Asia/Manila;
    Ma’anshan;CN;;Asia/Shanghai;
    Shah Alam;MY;;Asia/Kuala_Lumpur;
    Bağcılar;TR;;Europe/Istanbul;bagcilar
    Shizuishan;CN;;Asia/Shanghai;
    Kumamoto;JP;;Asia/Tokyo;
    Oyo;NG;;Africa/Lagos;
    Serang;ID;;Asia/Jakarta;
    Torreón;MX;;America/Monterrey;
    Deyang;CN;;Asia/Shanghai;
    Abeokuta;NG;;Africa/Lagos;
    Al Ḩudaydah;YE;;Asia/Aden;
    Yangquan;CN;;Asia/Shanghai;
    Akure;NG;;Africa/Lagos;
    Denver;US;Colorado;America/Denver;
    Osasco;BR;;America/Sao_Paulo;
    Kikolo;AO;;Africa/Luanda;
    Maianga;AO;;Africa/Luanda;
    São José dos Campos;BR;;America/Sao_Paulo;
    Álvaro Obregón;MX;;America/Mexico_City;
    Aihara;JP;;Asia/Tokyo;
    Evaton;ZA;;Africa/Johannesburg;
    Valenzuela;PH;;Asia/Manila;
    Muzaffarābād;PK;;Asia/Karachi;
    Okayama;JP;;Asia/Tokyo;
    San Luis Potosí;MX;;America/Monterrey;
    Aguascalientes;MX;;America/Mexico_City;
    General Santos;PH;;Asia/Manila;
    Zhumadian;CN;;Asia/Shanghai;
    Morādābād;IN;;Asia/Kolkata;
    Sagamihara;JP;;Asia/Tokyo;
    Qingshan;CN;;Asia/Shanghai;
    Mississauga;CA;Ontario;America/Toronto;
    Namangan;UZ;;Asia/Tashkent;
    Zaporizhzhya;UA;;Europe/Kyiv;
    Zanzibar;TZ;;Africa/Dar_es_Salaam;
    Saltillo;MX;;America/Monterrey;
    Latakia;SY;;Asia/Damascus;
    Subang Jaya;MY;;Asia/Kuala_Lumpur;
    Warangal;IN;;Asia/Kolkata;
    Paranaque City;PH;;Asia/Manila;
    Tolyatti;RU;;Europe/Samara;
    Santo Domingo Oeste;DO;;America/Santo_Domingo;
    Battagram;PK;;Asia/Karachi;
    Dhārāvi;IN;;Asia/Kolkata;
    Santo Domingo Este;DO;;America/Santo_Domingo;
    Suez;EG;;Africa/Cairo;
    Changzhi;CN;;Asia/Shanghai;
    Ribeirão Preto;BR;;America/Sao_Paulo;
    Agadir;MA;;Africa/Casablanca;
    Edogawe;JP;;Asia/Tokyo;
    Sarajevo;BA;;Europe/Sarajevo;bosna-sarai,sjj,saarayego,saireavo,saraeva,saraevo,saraevo osh,saragebo,saragiebo,saragievo,sarajeva,sarajevas,sarajevs,sarajevu,sarajewo,saraxevo,saraybosna,sarayevo,sarayevu,seraium,serayevo,szarajevo,vrh bosna,carayevo,sa la re wo,sai la ye fu,salayebo,saraevuo,sarajyww,sarayavea,sarayebho,sarayevho,sarayewo,sarayh ww,sarayww,sarayyfw,srayyfw,srayyww,sryybw
    Balikpapan;ID;;Asia/Makassar;
    Adachi;JP;;Asia/Tokyo;
    Changning;CN;;Asia/Shanghai;
    Bauchi;NG;;Africa/Lagos;
    Shizuoka;JP;;Asia/Tokyo;
    Tunis;TN;;Africa/Tunis;tun,tinis,tiwnis,tuenis,tuinis,tunes,tunez,tunis khot,tunis shaary,tunis-ville,tunisa,tunisas,tunisi,tunisin orn,tunisz,tunixi,tuniz,tunizo,tunus,tynida,chunisu,tu ni si,tu ni si shi,twiniseu,twns,twnys,twwns,tyunisa
    Zhangjiakou;CN;;Asia/Shanghai;
    Washington;US;District of Columbia;America/New_York;district of columbia,federal capital,federal city,federal town,ouasinkton,ranatakariahshne,territory of columbia,vashington,vasingtonas,vasingtonia,vasingtono,was,washington city,washington dc,waszyngton,hua sheng dun te qu,wosingteon dc
    Nashville;US;Tennessee;America/Chicago;
    Fuxin;CN;;Asia/Shanghai;
    Ta’if;SA;;Asia/Riyadh;
    Changsha;CN;;Asia/Shanghai;
    Huangshi;CN;;Asia/Shanghai;
    Liaoyang;CN;;Asia/Shanghai;
    Hlaingthaya;MM;;Asia/Yangon;
    Beira;MZ;;Africa/Maputo;
    Hongkou;CN;;Asia/Shanghai;
    Zaragoza;ES;;Europe/Madrid;
    Sevilla;ES;;Europe/Madrid;
    Baise;CN;;Asia/Shanghai;
    Pontianak;ID;;Asia/Pontianak;
    Situbondo;ID;;Asia/Jakarta;
    Agege;NG;;Africa/Lagos;
    Binzhou;CN;;Asia/Shanghai;
    Oklahoma City;US;Oklahoma;America/Chicago;
    Yuncheng;CN;;Asia/Shanghai;
    Dezhou;CN;;Asia/Shanghai;
    Dushanbe;TJ;;Asia/Dushanbe;dyu,djuschambe,doesjanbe,douchanbe,dusanbe,dusanbeo,duschanbe,dushambe,dusjanbe,duszanbe,dyushambe,jushambe,ntousanmpe,stalinabad,doushanbe,du shang bie,dusyanbe,dwshnbh,dwsnbh
    Cotonou;BJ;;Africa/Porto-Novo;
    El Paso;US;Texas;America/Denver;
    Gorakhpur;IN;;Asia/Kolkata;
    Guadalupe;MX;;America/Monterrey;
    Wrocław;PL;;Europe/Warsaw;wroclaw
    Denpasar;ID;;Asia/Makassar;
    Guntur;IN;;Asia/Kolkata;
    Katsina;NG;;Africa/Lagos;
    Sanmenxia;CN;;Asia/Shanghai;
    E’zhou;CN;;Asia/Shanghai;
    Madīnat an Naşr;EG;;Africa/Cairo;
    Camama;AO;;Africa/Luanda;
    Tabuk;SA;;Asia/Riyadh;
    Kitwe;ZM;;Africa/Lusaka;
    Bulawayo;ZW;;Africa/Harare;
    Mudanjiang;CN;;Asia/Shanghai;
    Aracaju;BR;;America/Maceio;
    Joinville;BR;;America/Sao_Paulo;
    Athens;GR;;Europe/Athens;ath,afina,afini,afiny,an aithin,ateena,atehny,aten,atena,atenai,atenas,atene,atenes,ateni,ateno,atenoj,ateny,athen,athena,athenae,athenai,athene,athenes,atheny,athina,athinai,athinia,atina,aþena,kota athena,lungsod ng athina,atene si,athensa,athyna,atn,etens,xethens,ya dian
    Zagreb;HR;;Europe/Zagreb;agram,andautonia,lungsod ng zagreb,sagrab,sagreb,sagwzlwgbouh,sakreb,zag,zabrag,zabreg,zagabbria,zagabria,zagavria,zagrab,zagrabia,zagreba,zagrebas,zagrebi,zagrebo,zagrebs,zagrep,zagrev,zagrzeb,zahreb,zankremp,zaqreb,cakirep,jagareba,jageulebeu,jagriba,jhagreba,sa ge lei bu,sa kerb,zagaraba,zaghrb,zagrb,zagurebu,zajryb,zghrb
    Leshan;CN;;Asia/Shanghai;
    Santo André;BR;;America/Sao_Paulo;
    Vancouver;CA;British Columbia;America/Vancouver;
    Rizhao;CN;;Asia/Shanghai;
    Helsinki;FI;;Europe/Helsinki;elsinki,elzinki,hel,heilsinci,helsenkis,helsingfors,helsingi,helsingia,helsinkis,helsinkium,helsinko,helsinky,helsinqui,helsinquia,helsset,khelsinki,khelzinki,lungsod ng helsinki,stadi,xelsinki,elcinki,hailasiki,he er xin ji,helasinki,helsingki,herushinki,hlsnky,hlsnqy,hlsynky,hlsynqy,hylsynky,ħelsinki
    Cheonan;KR;;Asia/Seoul;
    Acapulco de Juárez;MX;;America/Mexico_City;
    Dongcun;CN;;Asia/Shanghai;
    Banjarmasin;ID;;Asia/Makassar;
    Puducherry;IN;;Asia/Kolkata;
    Suining;CN;;Asia/Shanghai;
    Brampton;CA;Ontario;America/Toronto;
    Huangpu;CN;;Asia/Shanghai;
    Golfe;AO;;Africa/Luanda;
    Puyang;CN;;Asia/Shanghai;
    Soacha;CO;;America/Bogota;
    Boston;US;Massachusetts;America/New_York;
    Tlalnepantla;MX;;America/Mexico_City;
    Jājmau;IN;;Asia/Kolkata;
    Portland;US;Oregon;America/Los_Angeles;
    Calumbo;AO;;Africa/Luanda;
    Tlaquepaque;MX;;America/Mexico_City;
    Frankfurt am Main;DE;;Europe/Berlin;
    Macau;MO;;Asia/Macau;aomen,au-mun,aumwnz,aumyn,cidade de macau,cidade do santo nome de deus de macau,mfm,ma cao,macao,macaum,makaa,makaaw,makao,makaou,makau,makaw,makawo,makee,o-muong,ao men,maka,makavu,makayw,makkavu,mkaw
    Palermo;IT;;Europe/Rome;
    Izhevsk;RU;;Europe/Samara;
    Colombo;LK;;Asia/Colombo;cmb,columbo,columbum,kalomba,kolombas,kolombo,kolompo,kolonbo,ge lin bao,kalambo,kalombo,ke lun po,kealambea,kholambo,klmbw,kolabo,kolambo,kollombo,kolumpu,kolunbu,koronbo,kwlmbw,kwlwmbw,qwlwmbw
    Maturín;VE;;America/Caracas;
    Amravati;IN;;Asia/Kolkata;
    Lingyuan;CN;;Asia/Shanghai;
    Detroit;US;Michigan;America/Detroit;
    Mingguang;CN;;Asia/Shanghai;
    Osogbo;NG;;Africa/Lagos;
    Honchō;JP;;Asia/Tokyo;
    Bikaner;IN;;Asia/Kolkata;
    Jaboatão dos Guararapes;BR;;America/Recife;
    Hoji ya Henda;AO;;Africa/Luanda;
    Las Vegas;US;Nevada;America/Los_Angeles;
    New South Memphis;US;Tennessee;America/Chicago;
    Hwaseong-si;KR;;Asia/Seoul;
    Gold Coast;AU;Queensland;Australia/Brisbane;
    Łódź;PL;;Europe/Warsaw;lodz
    Jeonju;KR;;Asia/Seoul;
    Chongming;CN;;Asia/Shanghai;
    Al Aḩmadī;KW;;Asia/Kuwait;
    Cuenca;EC;;America/Guayaquil;
    Chisinau;MD;;Europe/Chisinau;kiv,kischinew,kiscinev,kishinef,kishinehu,kishinev,kishiniv,kishinjov,kisinaou,kisinev,kisineva,kisinevo,kisiniovas,kisinjev,kisinov,kisinyov,kisyneu,kiszyniow,rmo,cisinau,ji xi ne wu,kishinau,kisineou,kyshynaw,qysynb
    Likasi;CD;;Africa/Lubumbashi;
    Jambi City;ID;;Asia/Jakarta;
    Hebi;CN;;Asia/Shanghai;
    Comilla;BD;;Asia/Dhaka;
    Tshikapa;CD;;Africa/Lubumbashi;
    Chunian;PK;;Asia/Karachi;
    Kochi;IN;;Asia/Kolkata;
    Memphis;US;Tennessee;America/Chicago;
    Jingmen;CN;;Asia/Shanghai;
    Barnaul;RU;;Asia/Barnaul;
    Piura;PE;;America/Lima;
    Siping;CN;;Asia/Shanghai;
    Bhilai;IN;;Asia/Kolkata;
    Ndola;ZM;;Africa/Lusaka;
    Contagem;BR;;America/Sao_Paulo;
    Ulyanovsk;RU;;Europe/Ulyanovsk;
    Djibouti;DJ;;Africa/Djibouti;byen djibouti,cibuti,dinas jibwti,diobuiti,djiboeti,djibouti chhi,djibuti,dschibuti,dzhibuti,dzhybuci,dzibuti,dzibutis,dzjibuty,dzsibuti,gibuti,gibuto,gibutum,ilu djibouti,jib,jabuuti,jiboti,jibouti,jibuti,lungsod ng djibouti,mbanza ya djibuti,sita jibouti,syudad han djibouti,tzimpouti,xibuti,yibuti,zhibuti shaary,ci buti,ciputti,dzsybwty,gybwty,jbwty,ji bu de shi,ji bu ti cheng,jibuchi shi,jybwty,jybwwty
    Glasgow;GB;;Europe/London;
    Panshan;CN;;Asia/Shanghai;
    Louisville;US;Kentucky;America/Kentucky/Louisville;
    Irkutsk;RU;;Asia/Irkutsk;
    Ansan-si;KR;;Asia/Seoul;
    Al Mansurah;EG;;Africa/Cairo;
    Kermanshah;IR;;Asia/Tehran;
    Jiaozhou;CN;;Asia/Shanghai;
    Düsseldorf;DE;;Europe/Berlin;duesseldorf
    Suizhou;CN;;Asia/Shanghai;
    Villa Nueva;GT;;America/Guatemala;
    Khabarovsk;RU;;Asia/Vladivostok;
    Cuiabá;BR;;America/Cuiaba;
    Arusha;TZ;;Africa/Dar_es_Salaam;
    Feira de Santana;BR;;America/Bahia;
    Las Piñas;PH;;Asia/Manila;
    Chizhou;CN;;Asia/Shanghai;
    Coyoacán;MX;;America/Mexico_City;
    Stuttgart;DE;;Europe/Berlin;
    Ya'an;CN;;Asia/Shanghai;
    Cuttack;IN;;Asia/Kolkata;
    Borivli;IN;;Asia/Kolkata;
    Chiclayo;PE;;America/Lima;
    Yaroslavl;RU;;Europe/Moscow;
    Gothenburg;SE;;Europe/Stockholm;
    Kawaguchi;JP;;Asia/Tokyo;
    Bukit Rahman Putra;MY;;Asia/Kuala_Lumpur;
    Jhang Sadr;PK;;Asia/Karachi;
    Ha'il;SA;;Asia/Riyadh;
    Bhavnagar;IN;;Asia/Kolkata;
    Benoni;ZA;;Africa/Johannesburg;
    Vladivostok;RU;;Asia/Vladivostok;
    Tuxtla;MX;;America/Merida;
    Kryvyy Rih;UA;;Europe/Kyiv;
    Sanming;CN;;Asia/Shanghai;
    Islamabad;PK;;Asia/Karachi;isb,islamabada,islamabadas,islamabade,islamabadi,islamabado,islamahbad,islamampant,iszlamabad,aslam abad,isalamabada,iseullamabadeu,islamapat,isuramabado,xislamabad,yi si lan bao,yyslamabad,yyslamyabad
    Sāngli;IN;;Asia/Kolkata;
    Jamnagar;IN;;Asia/Kolkata;
    Lubango;AO;;Africa/Luanda;
    Pokhara;NP;;Asia/Kathmandu;
    Shuangyashan;CN;;Asia/Shanghai;
    Borama;SO;;Africa/Mogadishu;
    Pallabi;BD;;Asia/Dhaka;
    Luancheng;CN;;Asia/Shanghai;
    Makhachkala;RU;;Europe/Moscow;
    Anyang-si;KR;;Asia/Seoul;
    Huambo;AO;;Africa/Luanda;
    Samarkand;UZ;;Asia/Samarkand;
    Mengzi;CN;;Asia/Shanghai;
    Kagoshima;JP;;Asia/Tokyo;
    Mukalla;YE;;Asia/Aden;
    Rasht;IR;;Asia/Tehran;
    Mar del Plata;AR;;America/Argentina/Buenos_Aires;
    Essen;DE;;Europe/Berlin;
    Al Maḩallah al Kubrá;EG;;Africa/Cairo;
    Málaga;ES;;Europe/Madrid;
    Shekhupura;PK;;Asia/Karachi;
    Yingkou;CN;;Asia/Shanghai;
    Zhangzhou;CN;;Asia/Shanghai;
    Reynosa;MX;;America/Matamoros;
    Thuận An;VN;;Asia/Ho_Chi_Minh;
    Dortmund;DE;;Europe/Berlin;
    Suginami;JP;;Asia/Tokyo;
    Baltimore;US;Maryland;America/New_York;
    Itabashi;JP;;Asia/Tokyo;
    New Kingston;JM;;America/Jamaica;
    Pelentong;MY;;Asia/Kuala_Lumpur;
    Cimahi;ID;;Asia/Jakarta;
    Londrina;BR;;America/Sao_Paulo;
    Bucaramanga;CO;;America/Bogota;
    Genoa;IT;;Europe/Rome;
    Hachiōji;JP;;Asia/Tokyo;
    Nha Trang;VN;;Asia/Ho_Chi_Minh;
    Malacca;MY;;Asia/Kuala_Lumpur;
    Kerman;IR;;Asia/Tehran;
    Orūmīyeh;IR;;Asia/Tehran;
    Bahçelievler;TR;;Europe/Istanbul;
    Tanta;EG;;Africa/Cairo;
    Jammu;IN;;Asia/Kolkata;
    Iskandar Puteri;MY;;Asia/Kuala_Lumpur;
    Calamba;PH;;Asia/Manila;
    Tlalpan;MX;;America/Mexico_City;
    Herāt;AF;;Asia/Kabul;
    Dongsheng;CN;;Asia/Shanghai;
    Gujrat;PK;;Asia/Karachi;
    Tomsk;RU;;Asia/Tomsk;
    Ümraniye;TR;;Europe/Istanbul;uemraniye
    Shihezi;CN;;Asia/Shanghai;
    South Boston;US;Massachusetts;America/New_York;
    Nakuru;KE;;Africa/Nairobi;
    Hamilton;CA;Ontario;America/Toronto;
    Irbid;JO;;Asia/Amman;
    Manchester;GB;;Europe/London;
    Kota Bharu;MY;;Asia/Kuala_Lumpur;
    Surrey;CA;British Columbia;America/Vancouver;
    Meknes;MA;;Africa/Casablanca;
    Puente Alto;CL;;America/Santiago;
    Nyala;SD;;Africa/Khartoum;
    Xinmin;CN;;Asia/Shanghai;
    Dresden;DE;;Europe/Berlin;
    Orenburg;RU;;Asia/Yekaterinburg;
    Albuquerque;US;New Mexico;America/Denver;
    Bokāro;IN;;Asia/Kolkata;
    Asmara;ER;;Africa/Asmara;asm,asmar,asmaro,asmehra,asmera,aszmara,a si ma la,asamara,aseumala,asmrh,asmrt,asumara
    Sukkur;PK;;Asia/Karachi;
    Milwaukee;US;Wisconsin;America/Chicago;
    Chợ Lớn;VN;;Asia/Ho_Chi_Minh;
    Wenchang;CN;;Asia/Shanghai;
    Ile-Ife;NG;;Africa/Lagos;
    Gombe;NG;;Africa/Lagos;
    Hamhŭng;KP;;Asia/Pyongyang;
    Kemerovo;RU;;Asia/Novokuznetsk;
    Nasiriyah;IQ;;Asia/Baghdad;
    Bloemfontein;ZA;;Africa/Johannesburg;
    Sheffield;GB;;Europe/London;
    Santiago de Cuba;CU;;America/Havana;
    Cuautitlán Izcalli;MX;;America/Mexico_City;
    Benguela;AO;;Africa/Luanda;
    Chuxiong;CN;;Asia/Shanghai;
    Balbala;DJ;;Africa/Djibouti;
    Huaihua;CN;;Asia/Shanghai;
    Sishui;CN;;Asia/Shanghai;
    Muntinlupa;PH;;Asia/Manila;
    Bình Thạnh;VN;;Asia/Ho_Chi_Minh;
    Zahedan;IR;;Asia/Tehran;
    Banqiao;TW;;Asia/Taipei;
    Nanded;IN;;Asia/Kolkata;
    Kozhikode;IN;;Asia/Kolkata;
    Ulanqab;CN;;Asia/Shanghai;
    Cabinda;AO;;Africa/Luanda;
    Ajegunle;NG;;Africa/Lagos;
    Pristina;XK;;Europe/Belgrade;prn,prestena,prishhina,prishtina,prishtinae,prishtine,prisjtina,pristin,pristine,pristino,prisztina,prixtina,pryshcina,bryshtyna,peulisyutina,phrich ti na,piristina,prisatina,pryshtyna,prystynh,pu li shen di na,purishutina
    Ogbia;NG;;Africa/Lagos;
    Jiamusi;CN;;Asia/Shanghai;
    Korla;CN;;Asia/Shanghai;
    Kolhāpur;IN;;Asia/Kolkata;
    Porto Velho;BR;;America/Porto_Velho;
    San Miguel de Tucumán;AR;;America/Argentina/Tucuman;
    Kuantan;MY;;Asia/Kuala_Lumpur;
    Sevastopol;UA;;Europe/Simferopol;
    Nellore;IN;;Asia/Kolkata;
    Mirpur Model Thana;BD;;Asia/Dhaka;
    Bremen;DE;;Europe/Berlin;
    Wanning;CN;;Asia/Shanghai;
    Owerri;NG;;Africa/Lagos;
    Kota Kuala Muda;MY;;Asia/Kuala_Lumpur;
    Sungai Petani;MY;;Asia/Kuala_Lumpur;
    Xinzhou;CN;;Asia/Shanghai;
    Kotō;JP;;Asia/Tokyo;
    Kalaburagi;IN;;Asia/Kolkata;
    Tucson;US;Arizona;America/Phoenix;
    Selayang Baru Utara;MY;;Asia/Kuala_Lumpur;
    Vilnius;LT;;Europe/Vilnius;ivilnyusi,vno,vilna,vilnia,vilnias,vilniaus miestas,vilnious,vilnis,vilnjus,vilno,vilnues,vilnus,vilnyus,wilna,wilnius,wilno,wilnus,bilnyuseu,fylnyws,vhilniyasa,vilniusi,vilniyas,vuirinyusu,vylnyws,wei er niu si,wi lni xus,wlnys,wylnh,wylnyws
    Ajmer;IN;;Asia/Kolkata;
    Pingdu;CN;;Asia/Shanghai;
    Fresno;US;California;America/Los_Angeles;
    Mbeya;TZ;;Africa/Dar_es_Salaam;
    Juiz de Fora;BR;;America/Sao_Paulo;
    Jebel Ali;AE;;Asia/Dubai;
    Calabar;NG;;Africa/Lagos;
    Oujda;MA;;Africa/Casablanca;
    Novokuznetsk;RU;;Asia/Novokuznetsk;
    Ryazan’;RU;;Europe/Moscow;
    Ji’an;CN;;Asia/Shanghai;
    Sahiwal;PK;;Asia/Karachi;
    Mersin;TR;;Europe/Istanbul;
    Nilüfer;TR;;Europe/Istanbul;niluefer
    Leeds;GB;;Europe/London;
    Poznań;PL;;Europe/Warsaw;
    Aqsu;CN;;Asia/Shanghai;
    Ebute Ikorodu;NG;;Africa/Lagos;
    Ananindeua;BR;;America/Belem;
    Tanggu;CN;;Asia/Shanghai;
    Pasir Gudang;MY;;Asia/Kuala_Lumpur;
    Astrakhan;RU;;Europe/Astrakhan;
    Okara;PK;;Asia/Karachi;
    Nansana;UG;;Africa/Kampala;
    Kimhae;KR;;Asia/Seoul;
    Ar Raqqah;SY;;Asia/Damascus;
    Québec;CA;Quebec;America/Toronto;
    Cuauhtémoc;MX;;America/Mexico_City;
    Shangluo;CN;;Asia/Shanghai;
    Himeji;JP;;Asia/Tokyo;
    Ibagué;CO;;America/Bogota;
    Antwerp;BE;;Europe/Brussels;
    Assiut;EG;;Africa/Cairo;
    Hamadān;IR;;Asia/Tehran;
    Qionghai;CN;;Asia/Shanghai;
    Aparecida de Goiânia;BR;;America/Sao_Paulo;
    Cangzhou;CN;;Asia/Shanghai;
    Mohammadpur;BD;;Asia/Dhaka;
    Surakarta;ID;;Asia/Jakarta;
    Yuanping;CN;;Asia/Shanghai;
    San Salvador;SV;;America/El_Salvador;sal,salvador,san salbador,san salvado,san salvadoras,san salvadori,san salwador,san-salvador,san-salvadoro,sansalvadora,urbs sancti salvatoris,can calvator,san salvadwr,san salwadwr,san slfadwr,san-salvadori,sana salavadora,sana salvhadora,sana-salvadora,sansalbadoleu,sansalwadxr,sansarubadoru,sheng sa er wa duo,sn slwwdwr
    Beihai;CN;;Asia/Shanghai;
    Van;TR;;Europe/Istanbul;
    Sacramento;US;California;America/Los_Angeles;
    Thủ Đức;VN;;Asia/Ho_Chi_Minh;thu gjuc
    Üsküdar;TR;;Europe/Istanbul;ueskuedar
    Penza;RU;;Europe/Moscow;
    Mazār-e Sharīf;AF;;Asia/Kabul;
    Kandahār;AF;;Asia/Kabul;
    Hengshui;CN;;Asia/Shanghai;
    Dehradun;IN;;Asia/Kolkata;
    Erode;IN;;Asia/Kolkata;
    Lyon;FR;;Europe/Paris;
    Salta;AR;;America/Argentina/Salta;
    Serra;BR;;America/Sao_Paulo;
    Esenler;TR;;Europe/Istanbul;
    Daxing’anling;CN;;Asia/Shanghai;
    Qui Nhon;VN;;Asia/Ho_Chi_Minh;
    Al Fayyum;EG;;Africa/Cairo;
    Durgapur;IN;;Asia/Kolkata;
    Utsunomiya;JP;;Asia/Tokyo;
    Victoria de Durango;MX;;America/Monterrey;
    Belford Roxo;BR;;America/Sao_Paulo;
    Lisbon;PT;;Europe/Lisbon;felicitas julia,felicitas julia olissipo,lis,liospoin,lisabon,lisabona,lisboa,lisbona,lisbonne,lisbono,lisbonum,lisimba,lissabon,lisszabon,lizboa,lizbon,lizbona,lizpon,olisipo,olissipo,li si ben,lisabana,lisaboni,lisbana,lisbxn,liseubon,lshbwnt,lysabwn,lysbwn,risubon
    Rahim Yar Khan;PK;;Asia/Karachi;
    Ulhasnagar;IN;;Asia/Kolkata;
    Guangyuan;CN;;Asia/Shanghai;
    Loni;IN;;Asia/Kolkata;
    Siliguri;IN;;Asia/Kolkata;
    Nuremberg;DE;;Europe/Berlin;
    Niterói;BR;;America/Sao_Paulo;
    Ujjain;IN;;Asia/Kolkata;
    Hannover;DE;;Europe/Berlin;
    Edinburgh;GB;;Europe/London;
    Macapá;BR;;America/Belem;
    Xianning;CN;;Asia/Shanghai;
    Toulouse;FR;;Europe/Paris;
    Thembisa;ZA;;Africa/Johannesburg;
    Carrefour;HT;;America/Port-au-Prince;
    Matsuyama;JP;;Asia/Tokyo;
    Bilimora;IN;;Asia/Kolkata;
    Kasur;PK;;Asia/Karachi;
    Atlanta;US;Georgia;America/New_York;
    Heroica Matamoros;MX;;America/Matamoros;
    Makati City;PH;;Asia/Manila;
    Buda;HU;;Europe/Budapest;
    Mianzhu, Deyang, Sichuan;CN;;Asia/Shanghai;
    Tonghua;CN;;Asia/Shanghai;
    Naberezhnyye Chelny;RU;;Europe/Moscow;
    Lipetsk;RU;;Europe/Moscow;
    Kikwit;CD;;Africa/Kinshasa;
    Florianópolis;BR;;America/Sao_Paulo;
    Banan;CN;;Asia/Shanghai;
    Newcastle;AU;New South Wales;Australia/Sydney;
    Tuen Mun;HK;;Asia/Hong_Kong;
    Zhangye;CN;;Asia/Shanghai;
    Kirov;RU;;Europe/Kirov;
    Kashgar;CN;;Asia/Shanghai;
    Mukim Pulai;MY;;Asia/Kuala_Lumpur;
    Najrān;SA;;Asia/Riyadh;
    Karol Bāgh;IN;;Asia/Kolkata;
    Zhoukou;CN;;Asia/Shanghai;
    Leipzig;DE;;Europe/Berlin;
    Pingliang;CN;;Asia/Shanghai;
    Kalininskiy;RU;;Europe/Moscow;
    Duisburg;DE;;Europe/Berlin;
    Āsansol;IN;;Asia/Kolkata;
    Arāk;IR;;Asia/Tehran;
    Maipú;CL;;America/Santiago;
    Homyel';BY;;Europe/Minsk;
    Aktobe;KZ;;Asia/Aqtobe;
    Kota Kinabalu;MY;;Asia/Kuching;
    Jalalpur Pirwala;PK;;Asia/Karachi;
    Kota Damansara;MY;;Asia/Kuala_Lumpur;
    Kampung Larkin Lama;MY;;Asia/Kuala_Lumpur;
    Talatona;AO;;Africa/Luanda;
    Mangaluru;IN;;Asia/Kolkata;
    Zhucheng;CN;;Asia/Shanghai;
    Santa Marta;CO;;America/Bogota;
    Matsudo;JP;;Asia/Tokyo;
    Hāthazāri;BD;;Asia/Dhaka;
    Lapu-Lapu City;PH;;Asia/Manila;
    Karagandy;KZ;;Asia/Almaty;
    Loudi;CN;;Asia/Shanghai;
    Liverpool;GB;;Europe/London;
    Ichikawa;JP;;Asia/Tokyo;
    Sha Tin;HK;;Asia/Hong_Kong;
    Dera Ghazi Khan;PK;;Asia/Karachi;
    Hecun;CN;;Asia/Shanghai;
    Higashiosaka;JP;;Asia/Tokyo;
    Pindi Bhattian;PK;;Asia/Karachi;
    Cheboksary;RU;;Europe/Moscow;
    Pohang;KR;;Asia/Seoul;
    Shanwei;CN;;Asia/Shanghai;
    Montería;CO;;America/Bogota;
    Ruiru;KE;;Africa/Nairobi;
    Valledupar;CO;;America/Bogota;
    Belagavi;IN;;Asia/Kolkata;
    Ajman;AE;;Asia/Dubai;
    Jianshui;CN;;Asia/Shanghai;
    Sancaktepe;TR;;Europe/Istanbul;
    Port Sudan;SD;;Africa/Khartoum;
    Toluca;MX;;America/Mexico_City;
    Ciudad López Mateos;MX;;America/Mexico_City;
    Al Khuşūş;EG;;Africa/Cairo;
    Jeju City;KR;;Asia/Seoul;
    Gdańsk;PL;;Europe/Warsaw;
    Miami;US;Florida;America/New_York;
    Omaha;US;Nebraska;America/Chicago;
    Nishinomiya;JP;;Asia/Tokyo;
    Masina;CD;;Africa/Kinshasa;
    Sahāranpur;IN;;Asia/Kolkata;
    Vellore;IN;;Asia/Kolkata;
    Donghe;CN;;Asia/Shanghai;
    Kurashiki;JP;;Asia/Tokyo;
    Campos dos Goytacazes;BR;;America/Sao_Paulo;
    Angeles City;PH;;Asia/Manila;
    Bhātpāra;IN;;Asia/Kolkata;
    Jijiga;ET;;Africa/Addis_Ababa;
    Tula;RU;;Europe/Moscow;
    Najaf;IQ;;Asia/Baghdad;
    Raleigh;US;North Carolina;America/New_York;
    Imus;PH;;Asia/Manila;
    Xichang;CN;;Asia/Shanghai;
    Malegaon;IN;;Asia/Kolkata;
    Zaoyang;CN;;Asia/Shanghai;
    São José do Rio Preto;BR;;America/Sao_Paulo;
    Caxias do Sul;BR;;America/Sao_Paulo;
    Karabağlar;TR;;Europe/Istanbul;
    Okene;NG;;Africa/Lagos;
    Uijeongbu-si;KR;;Asia/Seoul;
    Bristol;GB;;Europe/London;
    East London;ZA;;Africa/Johannesburg;
    Chéngguān Qū;CN;;Asia/Shanghai;
    Yazd;IR;;Asia/Tehran;
    Hargeysa;SO;;Africa/Mogadishu;
    Ōita;JP;;Asia/Tokyo;
    Jincheng;CN;;Asia/Shanghai;
    Hongjiang;CN;;Asia/Shanghai;
    Modīnagar;IN;;Asia/Kolkata;
    Taoyuan;TW;;Asia/Taipei;
    Eldoret;KE;;Africa/Nairobi;
    Kansas City;US;Missouri;America/Chicago;
    Yan’an;CN;;Asia/Shanghai;
    Kaliningrad;RU;;Europe/Kaliningrad;
    Skopje;MK;;Europe/Skopje;escopia,skp,scopia,scupi,shkup,shkupi,skope,skopeia,skopia,skopie,skopiye,skopjo,skople,skoplie,skoplje,skopye,szkopje,ueskuep,uskub,askwbyt,askwpyh,s ko peiy,seukope,si ke pu li,skwbyh,sqwpyh,sukopie,uskup
    Kupang;ID;;Asia/Makassar;
    Vereeniging;ZA;;Africa/Johannesburg;
    The Hague;NL;;Europe/Amsterdam;
    Long Beach;US;California;America/Los_Angeles;
    Gaya;IN;;Asia/Kolkata;
    Iloilo;PH;;Asia/Manila;
    Shouguang;CN;;Asia/Shanghai;
    Jingdezhen;CN;;Asia/Shanghai;
    Murcia;ES;;Europe/Madrid;
    Mesa;US;Arizona;America/Phoenix;
    Halifax;CA;Nova Scotia;America/Halifax;
    Morogoro;TZ;;Africa/Dar_es_Salaam;
    Marikina City;PH;;Asia/Manila;
    Kenitra;MA;;Africa/Casablanca;
    Seeb;OM;;Asia/Muscat;
    Cilegon;ID;;Asia/Jakarta;
    Mykolayiv;UA;;Europe/Kyiv;
    Fukuyama;JP;;Asia/Tokyo;
    Staten Island;US;New York;America/New_York;
    Nanping;CN;;Asia/Shanghai;
    Pereira;CO;;America/Bogota;
    Ciudad Apodaca;MX;;America/Monterrey;
    São João de Meriti;BR;;America/Sao_Paulo;
    Ambattur;IN;;Asia/Kolkata;
    Kanazawa;JP;;Asia/Tokyo;
    Gonder;ET;;Africa/Addis_Ababa;
    Mandaluyong City;PH;;Asia/Manila;
    Mixco;GT;;America/Guatemala;
    Paju;KR;;Asia/Seoul;
    Jardim Presidente Dutra;BR;;America/Sao_Paulo;
    Longshan;CN;;Asia/Shanghai;
    Ikare;NG;;Africa/Lagos;
    Nova Vida;AO;;Africa/Luanda;
    Vũng Tàu;VN;;Asia/Ho_Chi_Minh;
    Maracay;VE;;America/Caracas;
    Tamale;GH;;Africa/Accra;
    Heyuan;CN;;Asia/Shanghai;
    Dĩ An;VN;;Asia/Ho_Chi_Minh;
    Kira;UG;;Africa/Kampala;
    Esna;EG;;Africa/Cairo;
    Huangshan;CN;;Asia/Shanghai;
    Ḩamāh;SY;;Asia/Damascus;
    Jalgaon;IN;;Asia/Kolkata;
    Kurnool;IN;;Asia/Kolkata;
    Yola;NG;;Africa/Lagos;
    Tieling;CN;;Asia/Shanghai;
    Rạch Giá;VN;;Asia/Ho_Chi_Minh;
    Amagasaki;JP;;Asia/Tokyo;
    Manado;ID;;Asia/Makassar;
    Santo Domingo de los Colorados;EC;;America/Guayaquil;
    Ţarţūs;SY;;Asia/Damascus;
    Mek'ele;ET;;Africa/Addis_Ababa;
    Nazrēt;ET;;Africa/Addis_Ababa;
    Colorado Springs;US;Colorado;America/Denver;
    Huancayo;PE;;America/Lima;
    Al Hillah;IQ;;Asia/Baghdad;
    Mbandaka;CD;;Africa/Kinshasa;
    Namp’o;KP;;Asia/Pyongyang;
    Malanje;AO;;Africa/Luanda;
    Ciudad General Escobedo;MX;;America/Monterrey;
    Bacolod City;PH;;Asia/Manila;
    Virginia Beach;US;Virginia;America/New_York;
    Wafangdian;CN;;Asia/Shanghai;
    Mansilingan;PH;;Asia/Manila;
    Kahama;TZ;;Africa/Dar_es_Salaam;
    Hsinchu;TW;;Asia/Taipei;
    Katsushika;JP;;Asia/Tokyo;
    Bornova;TR;;Europe/Istanbul;
    Rāmgundam;IN;;Asia/Kolkata;
    Batman;TR;;Europe/Istanbul;
    Yongji;CN;;Asia/Shanghai;
    Lishui;CN;;Asia/Shanghai;
    Udaipur;IN;;Asia/Kolkata;
    Warder;ET;;Africa/Addis_Ababa;
    Bắc Giang;VN;;Asia/Bangkok;
    Juba;SS;;Africa/Juba;djouba,dschuba,dzhuba,goba,jub,uula,jwba
    Eslamshahr;IR;;Asia/Tehran;
    Muratpaşa;TR;;Europe/Istanbul;
    Wenshan City;CN;;Asia/Shanghai;
    Şanlıurfa;TR;;Europe/Istanbul;sanliurfa
    Kursk;RU;;Europe/Moscow;
    Maheshtala;IN;;Asia/Kolkata;
    Nam Định;VN;;Asia/Bangkok;nam gjinh
    Constantine;DZ;;Africa/Algiers;
    Patiāla;IN;;Asia/Kolkata;
    Boksburg;ZA;;Africa/Johannesburg;
    Basuo;CN;;Asia/Shanghai;
    Campina Grande;BR;;America/Fortaleza;
    Ensenada;MX;;America/Tijuana;
    Elazığ;TR;;Europe/Istanbul;elazig
    Jundiaí;BR;;America/Sao_Paulo;
    Xochimilco;MX;;America/Mexico_City;
    Shyamnagar;IN;;Asia/Kolkata;
    Dasmariñas;PH;;Asia/Manila;
    Zhangjiajie;CN;;Asia/Shanghai;
    Mataram;ID;;Asia/Makassar;
    Korhogo;CI;;Africa/Abidjan;
    Piracicaba;BR;;America/Sao_Paulo;
    Fujisawa;JP;;Asia/Tokyo;
    Bissau;GW;;Africa/Bissau;bisao,bisau,bisau - bissau,bisauo,bisava,biso,bissa,bissao,mpissaou,oxb,sao jose de bissau,wisaw,bi shao,bis sea,bsaw,bysaw,bysayw,picavu
    Zhongxiang;CN;;Asia/Shanghai;
    Sandakan;MY;;Asia/Kuching;
    Mawlamyine;MM;;Asia/Yangon;
    Laval;CA;Quebec;America/Toronto;
    Palma;ES;;Europe/Madrid;
    Montes Claros;BR;;America/Sao_Paulo;
    Sunch’ŏn;KP;;Asia/Pyongyang;
    Sultangazi;TR;;Europe/Istanbul;
    Uyo;NG;;Africa/Lagos;
    Bei’an;CN;;Asia/Shanghai;
    Davangere;IN;;Asia/Kolkata;
    Macheng;CN;;Asia/Shanghai;
    Ado-Ekiti;NG;;Africa/Lagos;
    Manizales;CO;;America/Bogota;
    Masan;KR;;Asia/Seoul;
    Buôn Ma Thuột;VN;;Asia/Ho_Chi_Minh;
    Stavropol;RU;;Europe/Moscow;
    Shuozhou;CN;;Asia/Shanghai;
    Kashiwa;JP;;Asia/Tokyo;
    Ogbomoso;NG;;Africa/Lagos;
    Tel Aviv;IL;;Asia/Jerusalem;
    Buenaventura;CO;;America/Bogota;
    Welkom;ZA;;Africa/Johannesburg;
    Sham Shui Po;HK;;Asia/Hong_Kong;
    Machida;JP;;Asia/Tokyo;
    Venustiano Carranza;MX;;America/Mexico_City;
    Zagazig;EG;;Africa/Cairo;
    Vinnytsya;UA;;Europe/Kyiv;
    Ismailia;EG;;Africa/Cairo;
    Ningde;CN;;Asia/Shanghai;
    Akola;IN;;Asia/Kolkata;
    Kima Kieza;AO;;Africa/Luanda;
    Cusco;PE;;America/Lima;
    Jiuquan;CN;;Asia/Shanghai;
    Veracruz;MX;;America/Mexico_City;
    East Jerusalem;PS;;Asia/Hebron;
    Bryansk;RU;;Europe/Moscow;
    Maltepe;TR;;Europe/Istanbul;
    Sumgayit;AZ;;Asia/Baku;
    Tando Bago;PK;;Asia/Karachi;
    Kuala Terengganu;MY;;Asia/Kuala_Lumpur;
    Toyota;JP;;Asia/Tokyo;
    Matadi;CD;;Africa/Kinshasa;
    Al Kharj;SA;;Asia/Riyadh;
    Wong Tai Sin;HK;;Asia/Hong_Kong;
    Mandaluyong;PH;;Asia/Manila;
    Minna;NG;;Africa/Lagos;
    Xalapa de Enríquez;MX;;America/Mexico_City;
    Rajpur Sonarpur;IN;;Asia/Kolkata;
    Bratislava;SK;;Europe/Bratislava;an bhrataslaiv,bts,baratislawa,bracislava,bratislav,bratislava osh,bratislavae,bratislavo,bratislawa,bratisllava,bratisława,bratyslawa,bratysława,mpratislaba,posonium,pozsony,presbourg,presburg,presporok,prespurk,pressburg,preszburg,zrg,beulatiseullaba,bra ti sla wa,bratisalava,bratislabha,bratislavha,bratslawa,bratsylava,bratyslafa,bratyslava,bratyslaw,bu la di si la fa,burachisuravua,pirattislava
    Taman Petaling;MY;;Asia/Kuala_Lumpur;
    Shinagawa;JP;;Asia/Tokyo;
    Al Ḩasakah;SY;;Asia/Damascus;
    Luxor;EG;;Africa/Cairo;
    London;CA;Ontario;America/Toronto;
    Awasa;ET;;Africa/Addis_Ababa;
    Chimoio;MZ;;Africa/Maputo;
    Tando Allahyar;PK;;Asia/Karachi;
    Daloa;CI;;Africa/Abidjan;
    Bogura;BD;;Asia/Dhaka;
    Barra da Tijuca;BR;;America/Sao_Paulo;
    Dingxi;CN;;Asia/Shanghai;
    Bamenda;CM;;Africa/Douala;
    Tver;RU;;Europe/Moscow;
    Thái Nguyên;VN;;Asia/Bangkok;
    Boa Vista;BR;;America/Boa_Vista;
    Rio Branco;BR;;America/Rio_Branco;
    Oakland;US;California;America/Los_Angeles;
    Christchurch;NZ;;Pacific/Auckland;
    Korba;IN;;Asia/Kolkata;
    Takamatsu;JP;;Asia/Tokyo;
    Kowloon City;HK;;Asia/Hong_Kong;
    Santos;BR;;America/Sao_Paulo;
    Tirana;AL;;Europe/Tirane;tia,terana,theranda,tiorana,tiran,tiran khot,tiran-a,tiranae,tirane,tirano,trnava,tyrana,tyranna,de la na,tilana,tyrnh
    Petrolina;BR;;America/Recife;
    Mauá;BR;;America/Sao_Paulo;
    San Juan;PR;;America/Puerto_Rico;caparra,ciudad de puerto rico,portorico,prico,puerto rico,sju,saint iuan,saint john de porto rico,sainte jean de porto-rico,san chouan,san chuanas,san huan,san ian de porto rico,san ioanni,san jean de portorico,san juan batista de puerto rico,san juan bautistade de puerto rico,san juan de puerto rico,san khuan,san xoan,san xuan,san-juano,san-khuan,sanhuana,the city of saint john,ville de porto-rico,ville de sainte jean de porto rico,can van,saenhwan,san hwn,san khwan,san-khuani,sana huraana,sanfuan,sanhuan,sheng hu an
    Alor Setar;MY;;Asia/Kuala_Lumpur;
    Tongchuan;CN;;Asia/Shanghai;
    Pasay;PH;;Asia/Manila;
    Nuevo Laredo;MX;;America/Matamoros;
    Toyama;JP;;Asia/Tokyo;
    Tétouan;MA;;Africa/Casablanca;
    Zürich;CH;;Europe/Zurich;zuerich
    Beylikdüzü;TR;;Europe/Istanbul;beylikduezue
    Việt Trì;VN;;Asia/Bangkok;
    Azcapotzalco;MX;;America/Mexico_City;
    Tampa;US;Florida;America/New_York;
    Bunamwaya;UG;;Africa/Kampala;
    Magnitogorsk;RU;;Asia/Yekaterinburg;
    Tulsa;US;Oklahoma;America/Chicago;
    Jhānsi;IN;;Asia/Kolkata;
    Tseung Kwan O;HK;;Asia/Hong_Kong;
    Ciudad Bolívar;VE;;America/Caracas;
    Kampung Kangkar Teberau;MY;;Asia/Kuala_Lumpur;
    Koumassi;CI;;Africa/Abidjan;
    San Nicolás de los Garza;MX;;America/Monterrey;
    Guyuan;CN;;Asia/Shanghai;
    Wandsbek;DE;;Europe/Berlin;
    Minneapolis;US;Minnesota;America/Chicago;
    Jayapura;ID;;Asia/Jayapura;
    Thoothukudi;IN;;Asia/Kolkata;
    Ardabīl;IR;;Asia/Tehran;
    Ballari;IN;;Asia/Kolkata;
    Chaoyang;CN;;Asia/Shanghai;
    Gaza;PS;;Asia/Gaza;
    Maringá;BR;;America/Sao_Paulo;
    Yokosuka;JP;;Asia/Tokyo;
    Kom Ombo;EG;;Africa/Cairo;
    Saltivka;UA;;Europe/Kyiv;
    Nagasaki;JP;;Asia/Tokyo;
    Gujangbagh;CN;;Asia/Shanghai;
    Tonalá;MX;;America/Mexico_City;
    Zhijiang;CN;;Asia/Shanghai;
    Panama City;PA;;America/Panama;ciudad de panama,ciutat de panama,pty,panama,panama hiria,panama by,panama-stadt,panama-urbo,panama-stad,panamurbo,pole tou panama,ziuda de panama,ba na ma cheng,panama si,panama siti,panamashiti,panamasiti,pnmh syty,shhr panama
    Uvira;CD;;Africa/Lubumbashi;
    Hirakata;JP;;Asia/Tokyo;
    Ivanovo;RU;;Europe/Moscow;
    Cumaná;VE;;America/Caracas;
    Newcastle;ZA;;Africa/Johannesburg;
    Gumi;KR;;Asia/Seoul;
    Brno;CZ;;Europe/Prague;
    Jixi;CN;;Asia/Shanghai;
    Diadema;BR;;America/Sao_Paulo;
    Kuching;MY;;Asia/Kuching;
    Gifu;JP;;Asia/Tokyo;
    Caruaru;BR;;America/Recife;
    Tongling;CN;;Asia/Shanghai;
    Tarlac City;PH;;Asia/Manila;
    Toyonaka;JP;;Asia/Tokyo;
    Kassala;SD;;Africa/Khartoum;
    Miyazaki;JP;;Asia/Tokyo;
    Lekki;NG;;Africa/Lagos;
    Antofagasta;CL;;America/Santiago;
    Wah Cantt;PK;;Asia/Karachi;
    Bhāgalpur;IN;;Asia/Kolkata;
    Agartala;IN;;Asia/Kolkata;
    Bida;NG;;Africa/Lagos;
    Dayrah;AE;;Asia/Dubai;
    West Jerusalem;IL;;Asia/Jerusalem;
    Bunia;CD;;Africa/Lubumbashi;
    Antakya;TR;;Europe/Istanbul;
    Quận Mười;VN;;Asia/Ho_Chi_Minh;
    Sunshine Coast;AU;Queensland;Australia/Brisbane;
    Kisumu;KE;;Africa/Nairobi;
    Luhansk;UA;;Europe/Kyiv;
    Bengkulu;ID;;Asia/Jakarta;
    Barinas;VE;;America/Caracas;
    Hancheng;CN;;Asia/Shanghai;
    Vitória da Conquista;BR;;America/Bahia;
    Wichita;US;Kansas;America/Chicago;
    Al Hoceïma;MA;;Africa/Casablanca;
    Szczecin;PL;;Europe/Warsaw;
    Delmas;HT;;America/Port-au-Prince;
    Liaozhong;CN;;Asia/Shanghai;
    Vila Velha;BR;;America/Sao_Paulo;
    Bologna;IT;;Europe/Rome;
    Sejong;KR;;Asia/Seoul;
    Cazenga;AO;;Africa/Luanda;
    Samsun;TR;;Europe/Istanbul;
    Tallinn;EE;;Europe/Tallinn;castrum danorum,kallinn,kolyvan,lindanaes,lindanas,raeaeveli,reval,revel,raaveli,tll,taillinn,talin,talinas,talini,talino,talins,tallidn,tallin,tallin osh,tallina,tallinna,tallinna linn,ta lin,talina,tallyn,talyn,tarin,thallin n
    Tanga;TZ;;Africa/Dar_es_Salaam;
    El Obeid;SD;;Africa/Khartoum;
    Lobito;AO;;Africa/Luanda;
    Saurimo;AO;;Africa/Luanda;
    Bauru;BR;;America/Sao_Paulo;
    Bello;CO;;America/Bogota;
    Pasto;CO;;America/Bogota;
    Gaomi;CN;;Asia/Shanghai;
    Santa Fe;AR;;America/Argentina/Cordoba;
    San-Pédro;CI;;Africa/Abidjan;
    Gauriganj;IN;;Asia/Kolkata;
    Makurdi;NG;;Africa/Lagos;
    Palu;ID;;Asia/Makassar;
    Takoradi;GH;;Africa/Accra;
    Samut Prakan;TH;;Asia/Bangkok;
    Arlington;US;Texas;America/Chicago;
    Khamis Mushait;SA;;Asia/Riyadh;
    Ambato;EC;;America/Guayaquil;
    Heliopolis;EG;;Africa/Cairo;
    Carapicuíba;BR;;America/Sao_Paulo;
    Ojo de Agua;MX;;America/Mexico_City;
    Windhoek;NA;;Africa/Windhoek;gouintchouk,vindguk,vindhuk,vindhuka,vindhukas,vindhuko,vindkhuk,vinduque,vindxuk,vintchouk,wdh,windhuk,windoek,wynhoeke,binteuhukeu,uintofukku,vatahuka,vindahoka,vintok,wen de he ke,wen he ke,win dhuk,wwynthwq,wyndhwk,wyndhwq
    Abomey-Calavi;BJ;;Africa/Porto-Novo;
    Bochum;DE;;Europe/Berlin;
    Suita;JP;;Asia/Tokyo;
    Sector 3;RO;;Europe/Bucharest;
    Benito Juárez;MX;;America/Mexico_City;
    Chak Jhumra;PK;;Asia/Karachi;
    Kahramanmaraş;TR;;Europe/Istanbul;
    Chongzuo;CN;;Asia/Shanghai;
    Grajaú;BR;;America/Sao_Paulo;
    Okazaki;JP;;Asia/Tokyo;
    Xico;MX;;America/Mexico_City;
    Iztacalco;MX;;America/Mexico_City;
    Kākināda;IN;;Asia/Kolkata;
    Betim;BR;;America/Sao_Paulo;
    Las Palmas de Gran Canaria;ES;;Atlantic/Canary;
    Cotabato;PH;;Asia/Manila;
    Bawshar;OM;;Asia/Muscat;
    Latur;IN;;Asia/Kolkata;
    Tanzhou;CN;;Asia/Shanghai;
    Wellington;NZ;;Pacific/Auckland;hie-ling-dong,ouellinkton,te whanga-nui-a-tara,ueligitone,uelingtun,velingtan,velington,velingtona,velingtonas,velingtono,vellington,vellingtonia,vellinqton,wlg,welinton,wellinton,weolingtun,whanga-nui-a-tara,hui ling dun,oyelintana,raelintana,uerinton,vailigatana,velingatana,velingtana,velingtoni,velintan,vellingtan,wei ling dun,wellingtan,wellingteon,wlyngtwn,wylynghtwn,wylynjtwn
    Mazatlán;MX;;America/Mazatlan;
    Nizhny Tagil;RU;;Asia/Yekaterinburg;
    Irapuato;MX;;America/Mexico_City;
    Ichinomiya;JP;;Asia/Tokyo;
    Aswān;EG;;Africa/Cairo;
    Savar;BD;;Asia/Dhaka;
    Iaşi;RO;;Europe/Bucharest;
    Krugersdorp;ZA;;Africa/Johannesburg;
    Pānihāti;IN;;Asia/Kolkata;
    Shibganj;BD;;Asia/Dhaka;
    Caucaia;BR;;America/Fortaleza;
    Iquitos;PE;;America/Lima;
    Toyohashi;JP;;Asia/Tokyo;
    Hechuan;CN;;Asia/Shanghai;
    Pétionville;HT;;America/Port-au-Prince;
    Utrecht;NL;;Europe/Amsterdam;
    Rajamahendravaram;IN;;Asia/Kolkata;
    Cariacica;BR;;America/Sao_Paulo;
    Yogyakarta;ID;;Asia/Jakarta;
    Dhule;IN;;Asia/Kolkata;
    Yanzhou;CN;;Asia/Shanghai;
    Minato;JP;;Asia/Tokyo;
    Puchong;MY;;Asia/Kuala_Lumpur;
    Ondo;NG;;Africa/Lagos;
    Pingyin;CN;;Asia/Shanghai;
    Rohtak;IN;;Asia/Kolkata;
    Bhawana;PK;;Asia/Karachi;
    Rustenburg;ZA;;Africa/Johannesburg;
    Bakersfield;US;California;America/Los_Angeles;
    Xuanhua;CN;;Asia/Shanghai;
    Emalahleni;ZA;;Africa/Johannesburg;
    Bafoussam;CM;;Africa/Douala;
    Thủ Dầu Một;VN;;Asia/Ho_Chi_Minh;
    Takasaki;JP;;Asia/Tokyo;
    Seremban;MY;;Asia/Kuala_Lumpur;
    Miguel Hidalgo;MX;;America/Mexico_City;
    Nagano;JP;;Asia/Tokyo;
    Tawau;MY;;Asia/Kuching;
    Cardiff;GB;;Europe/London;
    Dachang;CN;;Asia/Shanghai;
    Đống Đa;VN;;Asia/Bangkok;gjong gja
    Chitungwiza;ZW;;Africa/Harare;
    Umuahia;NG;;Africa/Lagos;
    Puerto La Cruz;VE;;America/Caracas;
    Fenghuang;CN;;Asia/Shanghai;
    Uşak;TR;;Europe/Istanbul;
    Bharatpur;NP;;Asia/Kathmandu;
    Itaquaquecetuba;BR;;America/Sao_Paulo;
    Natore;BD;;Asia/Dhaka;
    6th of October City;EG;;Africa/Cairo;
    Leicester;GB;;Europe/London;
    Desna;UA;;Europe/Kyiv;
    Cascavel;BR;;America/Sao_Paulo;
    Sector 6;RO;;Europe/Bucharest;
    Canberra;AU;Australian Capital Territory;Australia/Sydney;cbr,camberra,canberrah,kamberra,kambra,kampera,kanapera,kanbera,kanbero,kanberr,kanberra,kanberrae,kanberre,kham-phi-la,kaenbeola,kainabara,kainberra,kan pei la,kanabera,kanbra,kanpara,kenabera,kyanabara,kyanabera,kyanbera,kynbra,qnbrh
    Avellaneda;AR;;America/Argentina/Buenos_Aires;
    Praia Grande;BR;;America/Sao_Paulo;
    Nara-shi;JP;;Asia/Tokyo;
    Florence;IT;;Europe/Rome;
    Ahilyanagar;IN;;Asia/Kolkata;
    Kollam;IN;;Asia/Kolkata;
    Huanggang;CN;;Asia/Shanghai;
    Bradford;GB;;Europe/London;
    Sukabumi;ID;;Asia/Jakarta;
    Bilāspur;IN;;Asia/Kolkata;
    Malabon;PH;;Asia/Manila;
    Franca;BR;;America/Sao_Paulo;
    Cleveland;US;Ohio;America/New_York;
    Iseyin;NG;;Africa/Lagos;
    Yenagoa;NG;;Africa/Lagos;
    Gboko;NG;;Africa/Lagos;
    Etobicoke;CA;Ontario;America/Toronto;
    Samba;AO;;Africa/Luanda;
    Olinda;BR;;America/Recife;
    Pyeongtaek;KR;;Asia/Seoul;
    Petare;VE;;America/Caracas;
    Bến Cát;VN;;Asia/Ho_Chi_Minh;
    Anqiu;CN;;Asia/Shanghai;
    Alanya;TR;;Europe/Istanbul;
    Larkana;PK;;Asia/Karachi;
    Al Qadarif;SD;;Africa/Khartoum;
    Hrodna;BY;;Europe/Minsk;
    Cibinong;ID;;Asia/Jakarta;
    Nawabshah;PK;;Asia/Karachi;
    New Orleans;US;Louisiana;America/Chicago;
    Keelung;TW;;Asia/Taipei;
    Malmö;SE;;Europe/Stockholm;malmoe
    Jizhou;CN;;Asia/Shanghai;
    Manukau City;NZ;;Pacific/Auckland;
    Maradi;NE;;Africa/Niamey;
    Burewala;PK;;Asia/Karachi;
    Ataşehir;TR;;Europe/Istanbul;
    Blumenau;BR;;America/Sao_Paulo;
    Nanqiao;CN;;Asia/Shanghai;
    Mingora;PK;;Asia/Karachi;
    Santarém;BR;;America/Santarem;
    Wuppertal;DE;;Europe/Berlin;
    Ulan-Ude;RU;;Asia/Irkutsk;
    Huocheng;CN;;Asia/Urumqi;
    Ijebu Ode;NG;;Africa/Lagos;
    Maseru;LS;;Africa/Maseru;msu,maserou,maseruo,mazerou,ma sai lu,ma se ru,ma xie lu,maceru,maselu,masrw,masyrw,msrw
    Bhilwara;IN;;Asia/Kolkata;
    Aurora;US;Colorado;America/Denver;
    Viciebsk;BY;;Europe/Minsk;
    Sultanbeyli;TR;;Europe/Istanbul;
    Taraz;KZ;;Asia/Almaty;
    Yangsan;KR;;Asia/Seoul;
    Dniprovskyi;UA;;Europe/Kyiv;
    San Jose del Monte;PH;;Asia/Manila;
    Abū al-Kahṣīb;IQ;;Asia/Baghdad;
    Gwangmyeong;KR;;Asia/Seoul;
    Zanjan;IR;;Asia/Tehran;
    Neiva;CO;;America/Bogota;
    Iwaki;JP;;Asia/Tokyo;
    Vladimir;RU;;Europe/Moscow;
    Tete;MZ;;Africa/Maputo;
    Bacoor;PH;;Asia/Manila;
    Uberaba;BR;;America/Sao_Paulo;
    Wakayama;JP;;Asia/Tokyo;
    Brahmapur;IN;;Asia/Kolkata;
    Fengshan;TW;;Asia/Taipei;
    Fatih;TR;;Europe/Istanbul;
    Misratah;LY;;Africa/Tripoli;
    Cuíto;AO;;Africa/Luanda;
    Benito Juarez;MX;;America/Mexico_City;
    Qyzylorda;KZ;;Asia/Qyzylorda;
    Sinjhoro;PK;;Asia/Karachi;
    Kawagoe;JP;;Asia/Tokyo;
    Takatsuki;JP;;Asia/Tokyo;
    Muzaffarpur;IN;;Asia/Kolkata;
    Tapachula de Córdova y Ordóñez;MX;;America/Merida;
    Lhoka;CN;;Asia/Shanghai;
    Villahermosa;MX;;America/Merida;
    Setapak;MY;;Asia/Kuala_Lumpur;
    Mahilioŭ;BY;;Europe/Minsk;
    Bandar Abbas;IR;;Asia/Tehran;
    Yunusobod;UZ;;Asia/Tashkent;
    Ras Al Khaimah;AE;;Asia/Dubai;
    Cabimas;VE;;America/Caracas;
    Kendari;ID;;Asia/Makassar;
    Honolulu;US;Hawaii;Pacific/Honolulu;
    Anaheim;US;California;America/Los_Angeles;
    Tarsus;TR;;Europe/Istanbul;
    Punāsa;IN;;Asia/Kolkata;
    Pengze;CN;;Asia/Shanghai;
    Bahir Dar;ET;;Africa/Addis_Ababa;
    Diepsloot;ZA;;Africa/Johannesburg;
    Xilinhot;CN;;Asia/Shanghai;
    São José dos Pinhais;BR;;America/Sao_Paulo;
    Quelimane;MZ;;Africa/Maputo;
    Arkhangel’sk;RU;;Europe/Moscow;
    Muzaffarnagar;IN;;Asia/Kolkata;
    Hulunbuir;CN;;Asia/Shanghai;
    Dumai;ID;;Asia/Jakarta;
    Shinjuku;JP;;Asia/Tokyo;
    Sikasso;ML;;Africa/Bamako;
    Sanandaj;IR;;Asia/Tehran;
    Chita;RU;;Asia/Chita;
    San Pedro;PH;;Asia/Manila;
    Alicante;ES;;Europe/Madrid;
    Bimbo;CF;;Africa/Bangui;
    Kalemyo;MM;;Asia/Yangon;
    Belfast;GB;;Europe/London;
    Long Bien;VN;;Asia/Bangkok;
    Camagüey;CU;;America/Havana;camagueey
    Bilbao;ES;;Europe/Madrid;
    Ambon;ID;;Asia/Jayapura;
    Brest;BY;;Europe/Minsk;
    Ribeirão das Neves;BR;;America/Sao_Paulo;
    Chifeng;CN;;Asia/Shanghai;
    Central Coast;AU;New South Wales;Australia/Sydney;
    Corrientes;AR;;America/Argentina/Cordoba;
    Hŭngnam;KP;;Asia/Pyongyang;
    Gwagwalada;NG;;Africa/Lagos;
    Avadi;IN;;Asia/Kolkata;
    Yunlong;CN;;Asia/Shanghai;
    Koshigaya;JP;;Asia/Tokyo;
    Coventry;GB;;Europe/London;
    Belgorod;RU;;Europe/Moscow;
    Toamasina;MG;;Indian/Antananarivo;
    Logan City;AU;Queensland;Australia/Brisbane;
    Ōtsu;JP;;Asia/Tokyo;
    Kosti;SD;;Africa/Khartoum;
    Qitaihe;CN;;Asia/Shanghai;
    Doha;QA;;Asia/Qatar;ad dawha,ad dawhah,ad doha,ad dowhah,ad-dauha,ad-dawhah,doh,daeuha,dauha,dawha,dawhat al qatar,dewhe,doho,dokha,dokhae,dokho,dooxa,duoha,ntocha,aaldawhat,aldwhh,aldwht,deaha,do ha,dohara,duo ha,dwhh,toka
    Kadapa;IN;;Asia/Kolkata;
    Nakano;JP;;Asia/Tokyo;
    Cirebon;ID;;Asia/Jakarta;
    Turmero;VE;;America/Caracas;
    Tokorozawa;JP;;Asia/Tokyo;
    Cabanatuan City;PH;;Asia/Manila;
    Pizhou;CN;;Asia/Shanghai;
    Darnytsya;UA;;Europe/Kyiv;
    Dire Dawa;ET;;Africa/Addis_Ababa;
    Annaba;DZ;;Africa/Algiers;
    Nice;FR;;Europe/Paris;
    Iligan;PH;;Asia/Manila;
    Soledad;CO;;America/Bogota;
    Temara;MA;;Africa/Casablanca;
    Paulista;BR;;America/Recife;
    Obalende;NG;;Africa/Lagos;
    Kukatpally;IN;;Asia/Kolkata;
    Laixi;CN;;Asia/Shanghai;
    Dihok;IQ;;Asia/Baghdad;
    Kaluga;RU;;Europe/Moscow;
    Bắc Từ Liêm;VN;;Asia/Ho_Chi_Minh;
    Celaya;MX;;America/Mexico_City;
    Serekunda;GM;;Africa/Banjul;
    Kafrul;BD;;Asia/Dhaka;
    Karşıyaka;TR;;Europe/Istanbul;karsiyaka
    Ḩadā’iq al Qubbah;EG;;Africa/Cairo;
    Port-Vladimir;RU;;Europe/Moscow;
    Makiyivka;UA;;Europe/Kyiv;
    West Raleigh;US;North Carolina;America/New_York;
    Cuernavaca;MX;;America/Mexico_City;
    Markham;CA;Ontario;America/Toronto;
    São Vicente;BR;;America/Sao_Paulo;
    Kaesŏng;KP;;Asia/Pyongyang;
    Tungi;BD;;Asia/Dhaka;
    Krasnogvargeisky;RU;;Europe/Moscow;
    Randburg;ZA;;Africa/Johannesburg;
    Safi;MA;;Africa/Casablanca;
    Simferopol;UA;;Europe/Simferopol;
    Lublin;PL;;Europe/Warsaw;
    Pelotas;BR;;America/Sao_Paulo;
    San José;CR;;America/Costa_Rica;sjo,san chose,san hose,san jose de costa rica,san jose i costa rica,san joze,san jusiy,san khose,san khoze,san xose,san-joseo,san-khaseh,san-khose,san-xose,sanhose,urbs sancti iosephi in costarica,can hoce,san jwz,san khwsyh,san khwzh,sana hoje,sana hose,sana hoze,sheng he xi,sn hwsh,syana hose
    Orlando;US;Florida;America/New_York;
    Viña del Mar;CL;;America/Santiago;
    Qazvin;IR;;Asia/Tehran;
    Asahikawa;JP;;Asia/Tokyo;
    Kāmārhāti;IN;;Asia/Kolkata;
    Tepic;MX;;America/Mazatlan;
    Wŏnju;KR;;Asia/Seoul;
    Wad Medani;SD;;Africa/Khartoum;
    Quận Mười Một;VN;;Asia/Ho_Chi_Minh;
    Nukus;UZ;;Asia/Samarkand;
    Konak;TR;;Europe/Istanbul;
    Maebashi;JP;;Asia/Tokyo;
    Kita;JP;;Asia/Tokyo;
    Ciudad Victoria;MX;;America/Monterrey;
    Soledad de Graciano Sánchez;MX;;America/Mexico_City;
    Kochi;JP;;Asia/Tokyo;
    Bielefeld;DE;;Europe/Berlin;
    Blida;DZ;;Africa/Algiers;
    Kwai Chung;HK;;Asia/Hong_Kong;
    Mandaue City;PH;;Asia/Manila;
    Ganja;AZ;;Asia/Baku;
    Khorramshahr;IR;;Asia/Tehran;
    Bonn;DE;;Europe/Berlin;
    Mathura;IN;;Asia/Kolkata;
    Hechi;CN;;Asia/Shanghai;
    Bydgoszcz;PL;;Europe/Warsaw;
    Smolensk;RU;;Europe/Moscow;
    Oral;KZ;;Asia/Oral;
    Khorramabad;IR;;Asia/Tehran;
    Soyapango;SV;;America/El_Salvador;
    Tongshan;CN;;Asia/Shanghai;
    Guédiawaye;SN;;Africa/Dakar;
    Plovdiv;BG;;Europe/Sofia;
    Ciudad Obregón;MX;;America/Hermosillo;
    Wŏnsan;KP;;Asia/Pyongyang;
    Brent;GB;;Europe/London;
    Pavlodar;KZ;;Asia/Almaty;
    Chānda;IN;;Asia/Kolkata;
    Canoas;BR;;America/Sao_Paulo;
    Kōriyama;JP;;Asia/Tokyo;
    Sochi;RU;;Europe/Moscow;
    Aksaray;TR;;Europe/Istanbul;
    Vijayapura;IN;;Asia/Kolkata;
    Chipata;ZM;;Africa/Lusaka;
    Chongjin;KP;;Asia/Pyongyang;
    Yanji;CN;;Asia/Shanghai;
    Roodepoort;ZA;;Africa/Johannesburg;
    Pucallpa;PE;;America/Lima;
    Mogi das Cruzes;BR;;America/Sao_Paulo;
    Córdoba;ES;;Europe/Madrid;
    Birkenhead;GB;;Europe/London;
    Nantes;FR;;Europe/Paris;
    Ilesa;NG;;Africa/Lagos;
    Pekalongan;ID;;Asia/Jakarta;
    Bhatara;BD;;Asia/Dhaka;
    Espoo;FI;;Europe/Helsinki;
    Kikuyu;KE;;Africa/Nairobi;
    Kluang;MY;;Asia/Kuala_Lumpur;
    Lincang;CN;;Asia/Shanghai;
    Nottingham;GB;;Europe/London;
    Ramiros;AO;;Africa/Luanda;
    Al ‘Amārah;IQ;;Asia/Baghdad;
    Volzhsky;RU;;Europe/Volgograd;
    Vaughan;CA;Ontario;America/Toronto;
    Xingyi;CN;;Asia/Shanghai;
    Shivamogga;IN;;Asia/Kolkata;
    Alwar;IN;;Asia/Kolkata;
    Uíge;AO;;Africa/Luanda;
    Taubaté;BR;;America/Sao_Paulo;
    Ixtapaluca;MX;;America/Mexico_City;
    Osh;KG;;Asia/Bishkek;
    Portoviejo;EC;;America/Guayaquil;
    Villavicencio;CO;;America/Bogota;
    Man’gyŏngdae-ri;KP;;Asia/Pyongyang;
    Camaçari;BR;;America/Bahia;
    San Miguelito;PA;;America/Panama;
    Shāhjānpur;IN;;Asia/Kolkata;
    Lexington;US;Kentucky;America/New_York;
    Tantou;CN;;Asia/Shanghai;
    Suzano;BR;;America/Sao_Paulo;
    Anápolis;BR;;America/Sao_Paulo;
    Kaech’ŏn;KP;;Asia/Pyongyang;
    Jūnāgadh;IN;;Asia/Kolkata;
    Islington;GB;;Europe/London;
    Hoa Lư;VN;;Asia/Bangkok;
    Holguín;CU;;America/Havana;
    Öskemen;KZ;;Asia/Almaty;oeskemen
    Tsuen Wan;HK;;Asia/Hong_Kong;
    Zinder;NE;;Africa/Niamey;
    Saransk;RU;;Europe/Moscow;
    Al Diwaniyah;IQ;;Asia/Baghdad;
    Varna;BG;;Europe/Sofia;
    Hafizabad;PK;;Asia/Karachi;
    Marne La Vallée;FR;;Europe/Paris;
    Palangkaraya;ID;;Asia/Pontianak;
    Damanhur;EG;;Africa/Cairo;
    Chiniot;PK;;Asia/Karachi;
    Popayán;CO;;America/Bogota;
    Reading;GB;;Europe/London;
    Geita;TZ;;Africa/Dar_es_Salaam;
    Constanţa;RO;;Europe/Bucharest;
    New Delhi;IN;;Asia/Kolkata;dellium novum,dilli,neo delchi,neu-delhi,nev deli,new dilli,niu deli,niw telhi,nju delkhi,nov-delhio,nova delhi,nova deli,nova-delhi,nove dilli,nueba deli,nueva delhi,nuova delhi,nyja deli,nyu deli,yeni delhi,dlhy aljdydt,naya dilli,niu-deli,niwde li,nyudelli,nyuderi,nyw dlhy,nywdlhy,putu tilli,xin de li
    Thessaloníki;GR;;Europe/Athens;
    Thiès;SN;;Africa/Dakar;
    Naha;JP;;Asia/Tokyo;
    Riverside;US;California;America/Los_Angeles;
    Baicheng;CN;;Asia/Shanghai;
    Chimbote;PE;;America/Lima;
    Bari;IT;;Europe/Rome;
    Barueri;BR;;America/Sao_Paulo;
    Corpus Christi;US;Texas;America/Chicago;
    Thrissur;IN;;Asia/Kolkata;
    Cherepovets;RU;;Europe/Moscow;
    Eloy Alfaro;EC;;America/Guayaquil;
    Hamburg-Nord;DE;;Europe/Berlin;
    Al-Kut;IQ;;Asia/Baghdad;
    Muar;MY;;Asia/Kuala_Lumpur;
    Şişli;TR;;Europe/Istanbul;
    Lexington-Fayette;US;Kentucky;America/New_York;
    Maroua;CM;;Africa/Douala;
    Kingston upon Hull;GB;;Europe/London;
    Preston;GB;;Europe/London;
    Lianshan;CN;;Asia/Shanghai;
    Denizli;TR;;Europe/Istanbul;
    Ikeja;NG;;Africa/Lagos;
    New Cairo;EG;;Africa/Cairo;
    Al Qāhirah al Jadīdah;EG;;Africa/Cairo;
    Vitória;BR;;America/Sao_Paulo;
    Palmira;CO;;America/Bogota;
    Vologda;RU;;Europe/Moscow;
    Iligan City;PH;;Asia/Manila;
    Catania;IT;;Europe/Rome;
    Jardim Angela;BR;;America/Sao_Paulo;
    Nizāmābād;IN;;Asia/Kolkata;
    Cincinnati;US;Ohio;America/New_York;
    Percut;ID;;Asia/Jakarta;
    Coatzacoalcos;MX;;America/Mexico_City;
    Santa Ana;US;California;America/Los_Angeles;
    Sariwŏn-si;KP;;Asia/Pyongyang;
    Botshabelo;ZA;;Africa/Johannesburg;
    Butuan;PH;;Asia/Manila;
    Shahrīār;IR;;Asia/Tehran;
    Qods;IR;;Asia/Tehran;
    Gia Lâm;VN;;Asia/Bangkok;
    Kurgan;RU;;Asia/Yekaterinburg;
    Tampico;MX;;America/Monterrey;
    Akowonjo;NG;;Africa/Lagos;
    Cabuyao;PH;;Asia/Manila;
    Tabora;TZ;;Africa/Dar_es_Salaam;
    Kasugai;JP;;Asia/Tokyo;
    An Nhơn;VN;;Asia/Ho_Chi_Minh;
    Alimosho;NG;;Africa/Lagos;
    Ciudad Benito Juárez;MX;;America/Monterrey;
    Münster;DE;;Europe/Berlin;muenster
    Mannheim;DE;;Europe/Berlin;
    Karawang;ID;;Asia/Jakarta;
    Akita;JP;;Asia/Tokyo;
    Tumkūr;IN;;Asia/Kolkata;
    Chinju;KR;;Asia/Seoul;
    Parbhani;IN;;Asia/Kolkata;
    Hisar;IN;;Asia/Kolkata;
    Iksan;KR;;Asia/Seoul;
    Fīrozābād;IN;;Asia/Kolkata;
    Palmas;BR;;America/Araguaina;
    Vladikavkaz;RU;;Europe/Moscow;
    Port-de-Paix;HT;;America/Port-au-Prince;
    Damietta;EG;;Africa/Cairo;
    Posadas;AR;;America/Argentina/Cordoba;
    Parauapebas;BR;;America/Belem;
    Brakpan;ZA;;Africa/Johannesburg;
    Stockton;US;California;America/Los_Angeles;
    Juazeiro do Norte;BR;;America/Fortaleza;
    Yokkaichi;JP;;Asia/Tokyo;
    Kulti;IN;;Asia/Kolkata;
    Tláhuac;MX;;America/Mexico_City;
    Sapele;NG;;Africa/Lagos;
    Kashan;IR;;Asia/Tehran;
    Kāshān;IR;;Asia/Tehran;
    Pittsburgh;US;Pennsylvania;America/New_York;
    Armenia;CO;;America/Bogota;
    Santa Catarina;MX;;America/Monterrey;
    Sumbawanga;TZ;;Africa/Dar_es_Salaam;
    Orël;RU;;Europe/Moscow;
    Akashi;JP;;Asia/Tokyo;
    Hai Bà Trưng;VN;;Asia/Bangkok;
    Kurume;JP;;Asia/Tokyo;
    Graz;AT;;Europe/Vienna;
    Saint Paul;US;Minnesota;America/Chicago;
    Nghi Sơn;VN;;Asia/Bangkok;
    Karnāl;IN;;Asia/Kolkata;
    Changyi;CN;;Asia/Shanghai;
    Ciudad del Este;PY;;America/Asuncion;
    Rosetta;EG;;Africa/Cairo;
    Barddhamān;IN;;Asia/Kolkata;
    Toshima;JP;;Asia/Tokyo;
    Kediri;ID;;Asia/Jakarta;
    Solwezi;ZM;;Africa/Lusaka;
    Hamburg-Mitte;DE;;Europe/Berlin;
    Augsburg;DE;;Europe/Berlin;
    South Dublin;IE;;Europe/Dublin;
    Valladolid;ES;;Europe/Madrid;
    Miri;MY;;Asia/Kuching;
    Xinyi;CN;;Asia/Shanghai;
    Mardan;PK;;Asia/Karachi;
    Surgut;RU;;Asia/Yekaterinburg;
    Swansea;GB;;Europe/London;
    San Pablo;PH;;Asia/Manila;
    Newcastle upon Tyne;GB;;Europe/London;
    Gundupālaiyam;IN;;Asia/Kolkata;
    Várzea Grande;BR;;America/Cuiaba;
    Gatineau;CA;Quebec;America/Toronto;
    Malir Cantonment;PK;;Asia/Karachi;
    Biñan;PH;;Asia/Manila;
    Yangshuo;CN;;Asia/Shanghai;
    Mérida;VE;;America/Caracas;
    Winejok;SS;;Africa/Juba;
    Batikent;TR;;Europe/Istanbul;
    Linqu;CN;;Asia/Shanghai;
    Uruapan;MX;;America/Mexico_City;
    Pātan;NP;;Asia/Kathmandu;
    Fergana;UZ;;Asia/Tashkent;
    Bahía Blanca;AR;;America/Argentina/Buenos_Aires;
    Santol;PH;;Asia/Manila;
    Kaolack;SN;;Africa/Dakar;
    Jember;ID;;Asia/Jakarta;
    Aomori;JP;;Asia/Tokyo;
    Bārāsat;IN;;Asia/Kolkata;
    Mulugu;IN;;Asia/Kolkata;
    Foz do Iguaçu;BR;;America/Sao_Paulo;
    Bihār Sharīf;IN;;Asia/Kolkata;
    Zaxo;IQ;;Asia/Baghdad;
    Tegal;ID;;Asia/Jakarta;
    Grozny;RU;;Europe/Moscow;
    Boma;CD;;Africa/Kinshasa;
    Bāli;IN;;Asia/Kolkata;
    Pu'er;CN;;Asia/Shanghai;
    Rāmpur;IN;;Asia/Kolkata;
    Darbhanga;IN;;Asia/Kolkata;
    Panipat;IN;;Asia/Kolkata;
    Białystok;PL;;Europe/Warsaw;bialystok
    Mwene;CD;;Africa/Lubumbashi;
    São José;BR;;America/Sao_Paulo;
    Rufisque;SN;;Africa/Dakar;
    Murmansk;RU;;Europe/Moscow;
    Tirupati;IN;;Asia/Kolkata;
    Southend-on-Sea;GB;;Europe/London;
    Petrópolis;BR;;America/Sao_Paulo;
    Guarujá;BR;;America/Sao_Paulo;
    Itajaí;BR;;America/Sao_Paulo;
    Lincoln;US;Nebraska;America/Chicago;
    Phu Quoc;VN;;Asia/Ho_Chi_Minh;
    Baiyin;CN;;Asia/Shanghai;
    Fukushima;JP;;Asia/Tokyo;
    Bergen;NO;;Europe/Oslo;
    Greater Noida;IN;;Asia/Kolkata;
    Noida;IN;;Asia/Kolkata;
    Tambov;RU;;Europe/Moscow;
    Vigo;ES;;Europe/Madrid;
    Aizawl;IN;;Asia/Kolkata;
    Banjarbaru;ID;;Asia/Makassar;
    Thanh Xuân;VN;;Asia/Bangkok;
    Al Hufūf;SA;;Asia/Riyadh;
    Cholula;MX;;America/Mexico_City;
    Gandhinagar;IN;;Asia/Kolkata;
    Semey;KZ;;Asia/Almaty;
    Cầu Giấy;VN;;Asia/Bangkok;
    Dindigul;IN;;Asia/Kolkata;
    Ponta Grossa;BR;;America/Sao_Paulo;
    Gaozhou;CN;;Asia/Shanghai;
    Kamoke;PK;;Asia/Karachi;
    Limeira;BR;;America/Sao_Paulo;
    Thanjavur;IN;;Asia/Kolkata;
    Kariega;ZA;;Africa/Johannesburg;
    Adıyaman;TR;;Europe/Istanbul;adiyaman
    Al Mubarraz;SA;;Asia/Riyadh;
    Resistencia;AR;;America/Argentina/Cordoba;
    Morioka;JP;;Asia/Tokyo;
    Atyrau;KZ;;Asia/Atyrau;
    Sector 2;RO;;Europe/Bucharest;
    Xiuying;CN;;Asia/Shanghai;
    San Cristóbal;VE;;America/Caracas;
    Cileungsi;ID;;Asia/Jakarta;
    Karīmnagar;IN;;Asia/Kolkata;
    Victoria;CA;British Columbia;America/Vancouver;
    Anchorage;US;Alaska;America/Anchorage;
    Dewas;IN;;Asia/Kolkata;
    Batna;DZ;;Africa/Algiers;
    Kaunas;LT;;Europe/Vilnius;
    Sonīpat;IN;;Asia/Kolkata;
    Machala;EC;;America/Guayaquil;
    Wiesbaden;DE;;Europe/Berlin;
    Meads;US;Kentucky;America/New_York;
    Kabwe;ZM;;Africa/Lusaka;
    Sinŭiju;KP;;Asia/Pyongyang;
    Meguro;JP;;Asia/Tokyo;
    Sector 4;RO;;Europe/Bucharest;
    Sumida;JP;;Asia/Tokyo;
    Ibaraki;JP;;Asia/Tokyo;
    Bắc Ninh;VN;;Asia/Bangkok;
    Ichalkaranji;IN;;Asia/Kolkata;
    Marienthal;DE;;Europe/Berlin;
    Phú Mỹ;VN;;Asia/Ho_Chi_Minh;
    Ceilândia;BR;;America/Sao_Paulo;
    Katowice;PL;;Europe/Warsaw;
    Adapazarı;TR;;Europe/Istanbul;adapazari
    Cluj-Napoca;RO;;Europe/Bucharest;
    Gunpo;KR;;Asia/Seoul;
    Songea;TZ;;Africa/Dar_es_Salaam;
    Butembo;CD;;Africa/Lubumbashi;
    Tacna;PE;;America/Lima;
    Tin Shui Wai;HK;;Asia/Hong_Kong;
    Long Xuyên;VN;;Asia/Ho_Chi_Minh;
    Bathinda;IN;;Asia/Kolkata;
    Henderson;US;Nevada;America/Los_Angeles;
    Jālna;IN;;Asia/Kolkata;
    Sekondi;GH;;Africa/Accra;
    São Gonçalo;BR;;America/Sao_Paulo;
    Kyengera;UG;;Africa/Kampala;
    Greensboro;US;North Carolina;America/New_York;
    Haifa;IL;;Asia/Jerusalem;
    Århus;DK;;Europe/Copenhagen;
    Dengzhou;CN;;Asia/Shanghai;
    Artux;CN;;Asia/Urumqi;
    Chuncheon;KR;;Asia/Seoul;
    Alto Barinas;VE;;America/Caracas;
    Mbour;SN;;Africa/Dakar;
    Brighton;GB;;Europe/London;
    Karlsruhe;DE;;Europe/Berlin;
    Port Moresby;PG;;Pacific/Port_Moresby;pom,po moresbi,port moresmpi,port morsbi,port morsbis,port-moresbo,port-morsbi,portmorsbi,portus moresbiensis,pot mosbi,puerto moresby,bwrt mwrsby,mo er ci bi gang,mo er zi bi gang,phxrt mxr sbi,porata moraisabi,porta moresbi,poteumoleujeubi,potomoresubi,pwrt mwrsby
    Minya;EG;;Africa/Cairo;
    Plano;US;Texas;America/Chicago;
    Marabá;BR;;America/Belem;
    Ichihara;JP;;Asia/Tokyo;
    Qibao;CN;;Asia/Shanghai;
    Kirāri Sulemānnagar;IN;;Asia/Kolkata;
    Cainta;PH;;Asia/Manila;
    Satna;IN;;Asia/Kolkata;
    Geelong;AU;Victoria;Australia/Melbourne;
    Chernihiv;UA;;Europe/Kyiv;
    Xinyuan;CN;;Asia/Shanghai;
    Chapecó;BR;;America/Sao_Paulo;
    Ba Vì;VN;;Asia/Bangkok;
    Valparaíso;CL;;America/Santiago;
    Ica;PE;;America/Lima;
    Purnia;IN;;Asia/Kolkata;
    Newark;US;New Jersey;America/New_York;
    Itagüí;CO;;America/Bogota;itaguei
    Villa Nicolás Romero;MX;;America/Mexico_City;
    Gebze;TR;;Europe/Istanbul;
    Lichinga;MZ;;Africa/Maputo;
    Narsingdi;BD;;Asia/Dhaka;
    Zeytinburnu;TR;;Europe/Istanbul;
    Ostrava;CZ;;Europe/Prague;
    Sfax;TN;;Africa/Tunis;
    Zumpango;MX;;America/Mexico_City;
    Merkezefendi;TR;;Europe/Istanbul;
    Madison;US;Wisconsin;America/Chicago;
    Bukhara;UZ;;Asia/Samarkand;
    Wollongong;AU;New South Wales;Australia/Sydney;
    Volta Redonda;BR;;America/Sao_Paulo;
    St. Louis;US;Missouri;America/Chicago;
    Poltava;UA;;Europe/Kyiv;
    Sumaré;BR;;America/Sao_Paulo;
    Brāhmanbāria;BD;;Asia/Dhaka;
    Efon-Alaaye;NG;;Africa/Lagos;
    Binjai;ID;;Asia/Jakarta;
    Pematangsiantar;ID;;Asia/Jakarta;
    Petrozavodsk;RU;;Europe/Moscow;
    Enshi;CN;;Asia/Shanghai;
    Taganrog;RU;;Europe/Moscow;
    Santa Teresa del Tuy;VE;;America/Caracas;
    Quảng Ngãi;VN;;Asia/Ho_Chi_Minh;
    Qarshi;UZ;;Asia/Samarkand;
    Tanghe;CN;;Asia/Shanghai;
    Demra;BD;;Asia/Dhaka;
    San Francisco Coacalco;MX;;America/Mexico_City;
    Sincelejo;CO;;America/Bogota;
    Kasangati;UG;;Africa/Kampala;
    Khomeynī Shahr;IR;;Asia/Tehran;
    Kostroma;RU;;Europe/Moscow;
    Imphal;IN;;Asia/Kolkata;
    Gagnoa;CI;;Africa/Abidjan;
    Ulu Bedok;SG;;Asia/Singapore;
    Bedok New Town;SG;;Asia/Singapore;
    Owo;NG;;Africa/Lagos;
    Suncheon;KR;;Asia/Seoul;
    Fangchenggang;CN;;Asia/Shanghai;
    Komsomolsk-on-Amur;RU;;Asia/Vladivostok;
    Abbottabad;PK;;Asia/Karachi;
    Kaili;CN;;Asia/Shanghai;
    Hakodate;JP;;Asia/Tokyo;
    Yamoussoukro;CI;;Africa/Abidjan;ask,giamoussoukro,jamusukra,jamusukras,jamusukro,jamusukro khot,yamosukro,yamousoukro,yamoussokro,yamoussoukrou,yamussukro,yamusukro,ya mu su ke lei,ya mu su ke luo,ya mussu kor,yamucukro,yamusasutro,yamusukaro,yamusukeulo,yamusukuro,yamwsswkrw,yamwswkrw,ywmwswkrw
    Bab Ezzouar;DZ;;Africa/Algiers;
    Strasbourg;FR;;Europe/Paris;
    Klein;US;Texas;America/Chicago;
    Saugor;IN;;Asia/Kolkata;
    Neihu;TW;;Asia/Taipei;
    Tsu;JP;;Asia/Tokyo;
    Xingning;CN;;Asia/Shanghai;
    Linxia Chengguanzhen;CN;;Asia/Shanghai;
    Khmelnytskyi;UA;;Europe/Kyiv;
    Kushinagar;IN;;Asia/Kolkata;
    Saddiqabad;PK;;Asia/Karachi;
    Loja;EC;;America/Guayaquil;
    Tai Po;HK;;Asia/Hong_Kong;
    Isfara;TJ;;Asia/Dushanbe;
    Luena;AO;;Africa/Luanda;
    Taboão da Serra;BR;;America/Sao_Paulo;
    Istaravshan;TJ;;Asia/Dushanbe;
    Turpan;CN;;Asia/Shanghai;
    Rourkela;IN;;Asia/Kolkata;
    Yao;JP;;Asia/Tokyo;
    Banī Suwayf;EG;;Africa/Cairo;
    Imperatriz;BR;;America/Fortaleza;
    Nagar Naluākot;BD;;Asia/Dhaka;
    Guantánamo;CU;;America/Havana;
    Baguio;PH;;Asia/Manila;
    Ar Rayyān;QA;;Asia/Qatar;
    Polokwane;ZA;;Africa/Johannesburg;
    Ljubljana;SI;;Europe/Ljubljana;aemona,jubaljana,lju,laibach,laiboch,lioumpliana,liubliana,liublianne,liublijana,liuibleana,ljubljan,ljubljana osh,ljubljanae,ljubljano,lubian-a,lubiana,lubiane,lubiann-a,lubjana,lublan,lublana,lubliano,lubljana,luebiana,lueblaen,lueblana,lyoubyana,lyublyana,liyubliyana,liyupliyana,lu bu er ya na,lub li ya na,lyubeullyana,lywblyana,ryuburyana,łubiana
    Jalālābād;AF;;Asia/Kabul;
    Deir ez-Zor;SY;;Asia/Damascus;
    Gijón;ES;;Europe/Madrid;
    Santa Maria;BR;;America/Sao_Paulo;
    Parnamirim;BR;;America/Fortaleza;
    Hafar Al-Batin;SA;;Asia/Riyadh;
    Kakogawachō-honmachi;JP;;Asia/Tokyo;
    Sector 5;RO;;Europe/Bucharest;
    Quận Sáu;VN;;Asia/Ho_Chi_Minh;
    Capao Redondo;BR;;America/Sao_Paulo;
    Mỹ Tho;VN;;Asia/Ho_Chi_Minh;
    Mito;JP;;Asia/Tokyo;
    Derby;GB;;Europe/London;
    Petaẖ Tiqva;IL;;Asia/Jerusalem;
    Dessie;ET;;Africa/Addis_Ababa;
    Hạ Long;VN;;Asia/Bangkok;
    Gelsenkirchen;DE;;Europe/Berlin;
    Longling County;CN;;Asia/Shanghai;
    Cherkasy;UA;;Europe/Kyiv;
    Malolos;PH;;Asia/Manila;
    Southampton;GB;;Europe/London;
    Kapar;MY;;Asia/Kuala_Lumpur;
    Çorum;TR;;Europe/Istanbul;
    Ghulja;CN;;Asia/Urumqi;
    Eimsbüttel;DE;;Europe/Berlin;eimsbuettel
    Merlo;AR;;America/Argentina/Buenos_Aires;
    Yeosu;KR;;Asia/Seoul;
    Durg;IN;;Asia/Kolkata;
    Fuling;CN;;Asia/Shanghai;
    Mokpo;KR;;Asia/Seoul;
    Birgañj;NP;;Asia/Kathmandu;
    Yoshkar-Ola;RU;;Europe/Moscow;
    Russeifa;JO;;Asia/Amman;
    Banda Aceh;ID;;Asia/Jakarta;
    Shibīn al Kawm;EG;;Africa/Cairo;
    Mirpur Khas;PK;;Asia/Karachi;
    Sengkang New Town;SG;;Asia/Singapore;
    Floridablanca;CO;;America/Bogota;
    Tokushima;JP;;Asia/Tokyo;
    Sterlitamak;RU;;Asia/Yekaterinburg;
    Anantapur;IN;;Asia/Kolkata;
    Gyeongsan-si;KR;;Asia/Seoul;
    Sohag;EG;;Africa/Cairo;
    Nagaoka;JP;;Asia/Tokyo;
    Sapopemba;BR;;America/Sao_Paulo;
    Saint-Marc;HT;;America/Port-au-Prince;
    Governador Valadares;BR;;America/Sao_Paulo;
    Eixample;ES;;Europe/Madrid;
    São Carlos;BR;;America/Sao_Paulo;
    Bagerhat;BD;;Asia/Dhaka;
    Az-Zuhūr;EG;;Africa/Cairo;
    Hà Tĩnh;VN;;Asia/Bangkok;
    Saskatoon;CA;Saskatchewan;America/Regina;
    Chengzhong;CN;;Asia/Shanghai;
    Djelfa;DZ;;Africa/Algiers;
    Chula Vista;US;California;America/Los_Angeles;
    Shimonoseki;JP;;Asia/Tokyo;
    Toledo;US;Ohio;America/New_York;
    Ulanhot;CN;;Asia/Shanghai;
    Kibaha;TZ;;Africa/Dar_es_Salaam;
    Hulan Ergi;CN;;Asia/Shanghai;
    Tampines Estate;SG;;Asia/Singapore;
    Bordeaux;FR;;Europe/Paris;
    Aachen;DE;;Europe/Berlin;
    Gent;BE;;Europe/Brussels;
    Gravataí;BR;;America/Sao_Paulo;
    Cité Soleil;HT;;America/Port-au-Prince;
    Mantampay;PH;;Asia/Manila;
    Ratlām;IN;;Asia/Kolkata;
    Nogales;MX;;America/Hermosillo;
    El Daein;SD;;Africa/Khartoum;
    Dezful;IR;;Asia/Tehran;
    Donghai;CN;;Asia/Shanghai;
    Gunsan;KR;;Asia/Seoul;
    Mossoró;BR;;America/Fortaleza;
    Macaé;BR;;America/Sao_Paulo;
    Rānipet;IN;;Asia/Kolkata;
    Porto-Novo;BJ;;Africa/Porto-Novo;borto-novo,porta-nova,porto neuvo,porto nobo,porto novas,porto novo,portonovo,portus novus,poto-novo,bo duo nuo fu,bo tu nu bu,bwrtw nwfw,poleutonobo,porato-novo,porto-novho,porutonobo,pwrtw nwbw,pwrtw nwww,pxr to-no wo,xin gang
    Chernivtsi;UA;;Europe/Kyiv;
    Jersey City;US;New Jersey;America/New_York;
    Manta;EC;;America/Guayaquil;
    Reno;US;Nevada;America/Los_Angeles;
    Bégoua;CF;;Africa/Bangui;
    Riobamba;EC;;America/Guayaquil;
    Sivas;TR;;Europe/Istanbul;
    Dourados;BR;;America/Campo_Grande;
    Rondonópolis;BR;;America/Cuiaba;
    Wolverhampton;GB;;Europe/London;
    Huayin;CN;;Asia/Shanghai;
    Pasarkemis;ID;;Asia/Jakarta;
    Fanling;HK;;Asia/Hong_Kong;
    Chiayi City;TW;;Asia/Taipei;
    Dongtai;CN;;Asia/Shanghai;
    Fuchū;JP;;Asia/Tokyo;
    Jurong Town;SG;;Asia/Singapore;
    Marāgheh;IR;;Asia/Tehran;
    Marāgheh;IR;;Asia/Tehran;
    Quilmes;AR;;America/Argentina/Buenos_Aires;
    Fukui-shi;JP;;Asia/Tokyo;
    Lal Bahadur Nagar;IN;;Asia/Kolkata;
    Mönchengladbach;DE;;Europe/Berlin;moenchengladbach
    Bagong Silang;PH;;Asia/Manila;
    Zhytomyr;UA;;Europe/Kyiv;
    Karamay;CN;;Asia/Shanghai;
    Sacomã;BR;;America/Sao_Paulo;
    Arrah;IN;;Asia/Kolkata;
    Tongliao;CN;;Asia/Shanghai;
    Bariadi;TZ;;Africa/Dar_es_Salaam;
    Antsirabe;MG;;Indian/Antananarivo;
    Chandler;US;Arizona;America/Phoenix;
    Yei;SS;;Africa/Juba;
    Chilanzar;UZ;;Asia/Tashkent;
    Tampere;FI;;Europe/Helsinki;
    Mahajanga;MG;;Indian/Antananarivo;
    Minato City;JP;;Asia/Tokyo;
    Fort Wayne;US;Indiana;America/Indiana/Indianapolis;
    Plymouth;GB;;Europe/London;
    Nianbo;CN;;Asia/Shanghai;
    Baranagar;IN;;Asia/Kolkata;
    Skardu;PK;;Asia/Karachi;
    Marawi City;PH;;Asia/Manila;
    Tampines New Town;SG;;Asia/Singapore;
    Embu das Artes;BR;;America/Sao_Paulo;
    Qo‘qon;UZ;;Asia/Tashkent;
    Jardim Sao Luis;BR;;America/Sao_Paulo;
    Tacloban;PH;;Asia/Manila;
    Rishon LeTsiyyon;IL;;Asia/Jerusalem;
    São José de Ribamar;BR;;America/Fortaleza;
    Changle;CN;;Asia/Shanghai;
    Gajuwaka;IN;;Asia/Kolkata;
    Srīpur;BD;;Asia/Dhaka;
    Jining;CN;;Asia/Shanghai;
    North Shore;NZ;;Pacific/Auckland;
    Hiratsuka;JP;;Asia/Tokyo;
    Stoke-on-Trent;GB;;Europe/London;
    Buffalo;US;New York;America/New_York;
    Verona;IT;;Europe/Rome;
    Ðà Lạt;VN;;Asia/Ho_Chi_Minh;da lat
    San Salvador de Jujuy;AR;;America/Argentina/Jujuy;
    Durham;US;North Carolina;America/New_York;
    Shiqi;CN;;Asia/Shanghai;
    Etāwah;IN;;Asia/Kolkata;
    Gasteiz / Vitoria;ES;;Europe/Madrid;
    Rugao;CN;;Asia/Shanghai;
    Gómez Palacio;MX;;America/Monterrey;
    St. Petersburg;US;Florida;America/New_York;
    L'Hospitalet de Llobregat;ES;;Europe/Madrid;
    Gdynia;PL;;Europe/Warsaw;
    Cilacap;ID;;Asia/Jakarta;
    Irvine;US;California;America/Los_Angeles;
    Kitchener;CA;Ontario;America/Toronto;
    Suicheng;CN;;Asia/Shanghai;
    Nada;CN;;Asia/Shanghai;
    Latina;ES;;Europe/Madrid;
    Los Mochis;MX;;America/Mazatlan;
    Bratsk;RU;;Asia/Irkutsk;
    Pachuca de Soto;MX;;America/Mexico_City;
    Chingola;ZM;;Africa/Lusaka;
    Sumy;UA;;Europe/Kyiv;
    Milton Keynes;GB;;Europe/London;
    Indaiatuba;BR;;America/Sao_Paulo;
    Laredo;US;Texas;America/Chicago;
    Juazeiro;BR;;America/Bahia;
    Vila Flor;AO;;Africa/Luanda;
    Germiston;ZA;;Africa/Johannesburg;
    Ñuñoa;CL;;America/Santiago;
    Parakou;BJ;;Africa/Porto-Novo;
    Isiro;CD;;Africa/Lubumbashi;
    Sari;IR;;Asia/Tehran;
    Tarakan;ID;;Asia/Makassar;
    Kenema;SL;;Africa/Freetown;
    Oaxaca;MX;;America/Mexico_City;
    Mossamedes;AO;;Africa/Luanda;
    Al Madīnah;IQ;;Asia/Baghdad;
    Hobart;AU;Tasmania;Australia/Hobart;
    Ikot Ekpene;NG;;Africa/Lagos;
    Woodlands;SG;;Asia/Singapore;
    Hanam;KR;;Asia/Seoul;
    Mueang Nonthaburi;TH;;Asia/Bangkok;
    Muridke;PK;;Asia/Karachi;
    Saint-Louis;SN;;Africa/Dakar;
    Batu Caves;MY;;Asia/Kuala_Lumpur;
    Novo Hamburgo;BR;;America/Sao_Paulo;
    Jurong West;SG;;Asia/Singapore;
    Singkawang;ID;;Asia/Pontianak;
    Cox’s Bāzār;BD;;Asia/Dhaka;
    Carabanchel;ES;;Europe/Madrid;
    Cotia;BR;;America/Sao_Paulo;
    Marg‘ilon;UZ;;Asia/Tashkent;
    Ambarnath;IN;;Asia/Kolkata;
    Godomè;BJ;;Africa/Porto-Novo;
    Naihāti;IN;;Asia/Kolkata;
    Braşov;RO;;Europe/Bucharest;
    Xuân Lộc;VN;;Asia/Ho_Chi_Minh;
    Richards Bay;ZA;;Africa/Johannesburg;
    Qina;EG;;Africa/Cairo;
    Bharatpur;IN;;Asia/Kolkata;
    Vantaa;FI;;Europe/Helsinki;
    Porto;PT;;Europe/Lisbon;
    Kiel;DE;;Europe/Berlin;
    El Fasher;SD;;Africa/Khartoum;
    Thiès Nones;SN;;Africa/Dakar;
    Suihua;CN;;Asia/Shanghai;
    Los Teques;VE;;America/Caracas;
    Santiago del Estero;AR;;America/Argentina/Cordoba;
    Sétif;DZ;;Africa/Algiers;
    Begusarai;IN;;Asia/Kolkata;
    Borūjerd;IR;;Asia/Tehran;
    Qarchak;IR;;Asia/Tehran;
    Afyonkarahisar;TR;;Europe/Istanbul;
    İskenderun;TR;;Europe/Istanbul;
    Santiago de Surco;PE;;America/Lima;
    Maracanaú;BR;;America/Fortaleza;
    Ota;NG;;Africa/Lagos;
    Thika;KE;;Africa/Nairobi;
    San Fernando;PH;;Asia/Manila;
    Menongue;AO;;Africa/Luanda;
    Ḩayy Khildā;JO;;Asia/Amman;
    Jacareí;BR;;America/Sao_Paulo;
    Jimma;ET;;Africa/Addis_Ababa;
    Timişoara;RO;;Europe/Bucharest;
    Santa Clara;CU;;America/Havana;
    Iwo;NG;;Africa/Lagos;
    A Coruña;ES;;Europe/Madrid;
    Libertad;PH;;Asia/Manila;
    Altona;DE;;Europe/Berlin;
    La Paz;MX;;America/Mazatlan;
    Singa;SD;;Africa/Khartoum;
    Colonia del Valle;MX;;America/Mexico_City;
    Niš;RS;;Europe/Belgrade;
    Kelar;IQ;;Asia/Baghdad;
    San Bernardo;CL;;America/Santiago;
    Sōka;JP;;Asia/Tokyo;
    Mzuzu;MW;;Africa/Blantyre;
    Navotas;PH;;Asia/Manila;
    Tiruvottiyūr;IN;;Asia/Kolkata;
    Cidade Ademar;BR;;America/Sao_Paulo;
    Burnaby;CA;British Columbia;America/Vancouver;
    Lubbock;US;Texas;America/Chicago;
    Palermo;AR;;America/Argentina/Buenos_Aires;
    Thị Trấn Đông Triều;VN;;Asia/Bangkok;thi tran gjong trieu
    Thuqbah;SA;;Asia/Riyadh;
    Yamagata;JP;;Asia/Tokyo;
    Tehuacán;MX;;America/Mexico_City;
    Guarenas;VE;;America/Caracas;
    Laferrere;AR;;America/Argentina/Buenos_Aires;
    Montpellier;FR;;Europe/Paris;
    Jimeta;NG;;Africa/Lagos;
    Częstochowa;PL;;Europe/Warsaw;
    Gāndhīdhām;IN;;Asia/Kolkata;
    Beibei;CN;;Asia/Shanghai;
    Insein;MM;;Asia/Yangon;
    City of Westminster;GB;;Europe/London;
    Gilbert;US;Arizona;America/Phoenix;
    Chemnitz;DE;;Europe/Berlin;
    Paraná;AR;;America/Argentina/Cordoba;
    San Miguel;SV;;America/El_Salvador;
    Shijie;CN;;Asia/Shanghai;
    Chitato;AO;;Africa/Luanda;
    Orsk;RU;;Asia/Yekaterinburg;
    Beykoz;TR;;Europe/Istanbul;
    Vanderbijlpark;ZA;;Africa/Johannesburg;
    Coro;VE;;America/Caracas;
    Americana;BR;;America/Sao_Paulo;
    Hami;CN;;Asia/Shanghai;
    Gaborone;BW;;Africa/Gaborone;gbe,gabaroneh,gaberones,gaberones village,gaberono,gaboron,gaboronas,igaborone,nkamporone,qaborone,gabolone,gaboroni,gabwrwn,gbrwn,gebaroni,goborni,haborone,jabwrwn,jia bai long li,jia bo long li,ka bo rone,kaparoni
    Al ‘Āshir min Ramaḑān;EG;;Africa/Cairo;
    Mau;IN;;Asia/Kolkata;
    Puerto Montt;CL;;America/Santiago;
    Northampton;GB;;Europe/London;
    Juliaca;PE;;America/Lima;
    Fuji;JP;;Asia/Tokyo;
    Gyeongju;KR;;Asia/Seoul;
    Águas Lindas de Goiás;BR;;America/Sao_Paulo;
    Sinfra;CI;;Africa/Abidjan;
    Kaliakair;BD;;Asia/Dhaka;
    Syktyvkar;RU;;Europe/Moscow;
    Gorgān;IR;;Asia/Tehran;
    Nizhnevartovsk;RU;;Asia/Yekaterinburg;
    Shahkot;PK;;Asia/Karachi;
    Groningen;NL;;Europe/Amsterdam;
    Biratnagar;NP;;Asia/Kathmandu;
    Braunschweig;DE;;Europe/Berlin;
    Valera;VE;;America/Caracas;
    Sīkar;IN;;Asia/Kolkata;
    Bago;MM;;Asia/Yangon;
    Magdeburg;DE;;Europe/Berlin;
    Baruta;VE;;America/Caracas;
    Puente de Vallecas;ES;;Europe/Madrid;
    Magé;BR;;America/Sao_Paulo;
    Trabzon;TR;;Europe/Istanbul;
    Tri-Cities;US;Washington;America/Los_Angeles;
    Jessore;BD;;Asia/Dhaka;
    Manisa;TR;;Europe/Istanbul;
    Arapiraca;BR;;America/Maceio;
    Rivne;UA;;Europe/Kyiv;
    Padangsidempuan;ID;;Asia/Jakarta;
    Probolinggo;ID;;Asia/Jakarta;
    Sabzevar;IR;;Asia/Tehran;
    Musaffah;AE;;Asia/Dubai;
    Brasilandia;BR;;America/Sao_Paulo;
    Sasebo;JP;;Asia/Tokyo;
    Angarsk;RU;;Asia/Irkutsk;
    Mar’ino;RU;;Europe/Moscow;
    Ramagundam;IN;;Asia/Kolkata;
    Hāpur;IN;;Asia/Kolkata;
    Chigasaki;JP;;Asia/Tokyo;
    Toli-Toli;ID;;Asia/Makassar;
    Chōfu;JP;;Asia/Tokyo;
    Berbera;SO;;Africa/Mogadishu;
    Jiyuan;CN;;Asia/Shanghai;
    Yamato;JP;;Asia/Tokyo;
    Man;CI;;Africa/Abidjan;
    Bahawalnagar;PK;;Asia/Karachi;
    Bahawalnagar;PK;;Asia/Karachi;
    Novorossiysk;RU;;Europe/Moscow;
    Tsukuba;JP;;Asia/Tokyo;
    Arica;CL;;America/Santiago;
    Peñalolén;CL;;America/Santiago;
    Rio Verde;BR;;America/Sao_Paulo;
    Laohekou;CN;;Asia/Shanghai;
    Hải Dương;VN;;Asia/Bangkok;
    Winston-Salem;US;North Carolina;America/New_York;
    Farrukhābād;IN;;Asia/Kolkata;
    Matsumoto;JP;;Asia/Tokyo;
    Alappuzha;IN;;Asia/Kolkata;
    Itapevi;BR;;America/Sao_Paulo;
    Katihar;IN;;Asia/Kolkata;
    Buenaventura;CO;;America/Bogota;
    Ciudad Ojeda;VE;;America/Caracas;
    Gucun;CN;;Asia/Shanghai;
    Glendale;US;Arizona;America/Phoenix;
    Xiulin;CN;;Asia/Shanghai;
    Navegantes;AO;;Africa/Luanda;
    Bunkyo;JP;;Asia/Tokyo;
    Itaboraí;BR;;America/Sao_Paulo;
    Klang;MY;;Asia/Kuala_Lumpur;
    Golestān;IR;;Asia/Tehran;
    Almendares;CU;;America/Havana;
    Vyhurivshchyna-Troyeshchyna;UA;;Europe/Kyiv;
    Khimki;RU;;Europe/Moscow;
    Horlivka;UA;;Europe/Kyiv;
    Nacala;MZ;;Africa/Maputo;
    Obolon;UA;;Europe/Kyiv;
    Xiantao;CN;;Asia/Shanghai;
    Nalchik;RU;;Europe/Moscow;
    Hachinohe;JP;;Asia/Tokyo;
    Sete Lagoas;BR;;America/Sao_Paulo;
    Osan;KR;;Asia/Seoul;
    Fuencarral;ES;;Europe/Madrid;
    Lille;FR;;Europe/Paris;
    Neyagawa;JP;;Asia/Tokyo;
    Ormoc;PH;;Asia/Manila;
    Cabo Frio;BR;;America/Sao_Paulo;
    Magdalena Contreras;MX;;America/Mexico_City;
    Nāgarpur;BD;;Asia/Dhaka;
    Kasulu;TZ;;Africa/Dar_es_Salaam;
    Ngaoundéré;CM;;Africa/Douala;
    Ivano-Frankivsk;UA;;Europe/Kyiv;
    Balıkesir;TR;;Europe/Istanbul;balikesir
    Temuco;CL;;America/Santiago;
    Norfolk;US;Virginia;America/New_York;
    Krefeld;DE;;Europe/Berlin;
    Halle (Saale);DE;;Europe/Berlin;
    Sri Ganganagar;IN;;Asia/Kolkata;
    Marília;BR;;America/Sao_Paulo;
    Amarapura;MM;;Asia/Yangon;
    Kilamba;AO;;Africa/Luanda;
    Āmol;IR;;Asia/Tehran;
    Freiburg;DE;;Europe/Berlin;
    Athlone;ZA;;Africa/Johannesburg;
    Batangas;PH;;Asia/Manila;
    Al Jubayl;SA;;Asia/Riyadh;
    Tŏkch’ŏn;KP;;Asia/Pyongyang;
    Oldham;GB;;Europe/London;
    Pathein;MM;;Asia/Yangon;
    Hialeah;US;Florida;America/New_York;
    Kunri;PK;;Asia/Karachi;
    Sylhet;BD;;Asia/Dhaka;
    Paarl;ZA;;Africa/Johannesburg;
    Garland;US;Texas;America/Chicago;
    Podgorica;ME;;Europe/Podgorica;birziminium,padgoryca,podgairitse,podgoricae,podgoricja,podgorico,podgorika,podgoritsa,podgoritza,podgorytsa,podqoritsa,podugorica,pontnkoritsa,tgd,titograd,bo de ge li cha,bwdghwrytsa,padagoritasa,phx dk xrit sa,podagorika,podeugolicha,podogoritsua,potkorikka,pwdgwrytsa,pwdgwryzh
    Scottsdale;US;Arizona;America/Phoenix;
    Hortolândia;BR;;America/Sao_Paulo;
    Irving;US;Texas;America/Chicago;
    Centurion;ZA;;Africa/Johannesburg;
    Qingzhou;CN;;Asia/Shanghai;
    Pākdasht;IR;;Asia/Tehran;
    Kajang;MY;;Asia/Kuala_Lumpur;
    Campo Limpo;BR;;America/Sao_Paulo;
    Yuci;CN;;Asia/Shanghai;
    Sant Martí;ES;;Europe/Madrid;
    Eindhoven;NL;;Europe/Amsterdam;
    Boise;US;Idaho;America/Boise;
    Batumi;GE;;Asia/Tbilisi;
    Rewa;IN;;Asia/Kolkata;
    Sahiwal;PK;;Asia/Karachi;
    Yakutsk;RU;;Asia/Yakutsk;
    Bole;CN;;Asia/Shanghai;
    Muzaffargarh;PK;;Asia/Karachi;
    Chesapeake;US;Virginia;America/New_York;
    Uluberiya;IN;;Asia/Kolkata;
    Ipatinga;BR;;America/Sao_Paulo;
    Dali;CN;;Asia/Shanghai;
    Najafābād;IR;;Asia/Tehran;
    Thành Phố Bà Rịa;VN;;Asia/Ho_Chi_Minh;
    Georgetown;GY;;America/Guyana;demerara,dzhordzhtaun,dzordztaun,dzordztauna,dzordztaunas,dzordztauns,geo,georgetown i guyana,georgiopolis,georgurbo,gorgtauno,jojton,tzortztaoun,zhorzhtaun,cxrc thawn,jojitaun,jorjtavun,jwrj tawn,jwrj twghn,qiao zhi dui,qiao zhi dun,zuo zhi cheng
    Xiangxiang;CN;;Asia/Shanghai;
    Kismayo;SO;;Africa/Mogadishu;
    North Las Vegas;US;Nevada;America/Los_Angeles;
    Elche;ES;;Europe/Madrid;
    Presidente Prudente;BR;;America/Sao_Paulo;
    Sivakasi;IN;;Asia/Kolkata;
    Kindu;CD;;Africa/Lubumbashi;
    Digri;PK;;Asia/Karachi;
    Nizhnekamsk;RU;;Europe/Moscow;
    Karur;IN;;Asia/Kolkata;
    Lubuklinggau;ID;;Asia/Jakarta;
    Craiova;RO;;Europe/Bucharest;
    Rāichūr;IN;;Asia/Kolkata;
    Pallāvaram;IN;;Asia/Kolkata;
    Danlí;HN;;America/Tegucigalpa;
    Yongkang;TW;;Asia/Taipei;
    Bo;SL;;Africa/Freetown;
    Granada;ES;;Europe/Madrid;
    Ooty;IN;;Asia/Kolkata;
    Saga;JP;;Asia/Tokyo;
    Magugpo Poblacion;PH;;Asia/Manila;
    Dzerzhinsk;RU;;Europe/Moscow;
    Pemba;MZ;;Africa/Maputo;
    Geoje;KR;;Asia/Seoul;
    Teluk Intan;MY;;Asia/Kuala_Lumpur;
    Singida;TZ;;Africa/Dar_es_Salaam;
    Kigoma;TZ;;Africa/Dar_es_Salaam;
    Colombo;BR;;America/Sao_Paulo;
    Fremont;US;California;America/Los_Angeles;
    Kampong Baharu Cheras Batu Sebelas;MY;;Asia/Kuala_Lumpur;
    Viamão;BR;;America/Sao_Paulo;
    Jiayuguan;CN;;Asia/Shanghai;
    Abadan;IR;;Asia/Tehran;
    Taytay;PH;;Asia/Manila;
    Phổ Yên;VN;;Asia/Bangkok;
    Neuquén;AR;;America/Argentina/Salta;
    Divinópolis;BR;;America/Sao_Paulo;
    Türkmenabat;TM;;Asia/Ashgabat;tuerkmenabat
    Shibuya;JP;;Asia/Tokyo;
    Sơn Tây;VN;;Asia/Bangkok;
    Ninh Hòa;VN;;Asia/Ho_Chi_Minh;
    Pasir Mas;MY;;Asia/Kuala_Lumpur;
    Purwokerto;ID;;Asia/Jakarta;
    José C. Paz;AR;;America/Argentina/Buenos_Aires;
    Marka;SO;;Africa/Mogadishu;
    Pāli;IN;;Asia/Kolkata;
    Atani;NG;;Africa/Lagos;
    Ḩalwān;EG;;Africa/Cairo;
    Mariupol;UA;;Europe/Kyiv;
    Bnei Brak;IL;;Asia/Jerusalem;
    Huanren;CN;;Asia/Shanghai;
    Changzheng;CN;;Asia/Shanghai;
    Kasukabe;JP;;Asia/Tokyo;
    Paris 15 Vaugirard;FR;;Europe/Paris;
    Windsor;CA;Ontario;America/Toronto;
    Hosūr;IN;;Asia/Kolkata;
    Spokane;US;Washington;America/Los_Angeles;
    Tripoli;LB;;Asia/Beirut;
    Longueuil;CA;Quebec;America/Toronto;
    Ordu;TR;;Europe/Istanbul;
    San Fernando de Apure;VE;;America/Caracas;
    Croix-des-Bouquets;HT;;America/Port-au-Prince;
    Lucena;PH;;Asia/Manila;
    Yishun New Town;SG;;Asia/Singapore;
    Vizianagaram;IN;;Asia/Kolkata;
    Ashdod;IL;;Asia/Jerusalem;
    Jinchang;CN;;Asia/Shanghai;
    Phan Thiết;VN;;Asia/Ho_Chi_Minh;
    Şabyā;SA;;Asia/Riyadh;
    Netanya;IL;;Asia/Jerusalem;
    Ciudad Lineal;ES;;Europe/Madrid;
    Meycauayan;PH;;Asia/Manila;
    Aliayabiagba;NG;;Africa/Lagos;
    Bexley;GB;;Europe/London;
    Nassau;BS;;America/Nassau;city of nassau,nas,nasau,nasauo,naso,nassaou,nassau city,nassau pa bahamas,na sao,nasaw,nasayw,nasea,nasso,neco,nsaw
    San Lorenzo;PY;;America/Asuncion;
    Rennes;FR;;Europe/Paris;
    Mohammedia;MA;;Africa/Casablanca;
    Guatire;VE;;America/Caracas;
    Tanjung Pinang;ID;;Asia/Jakarta;
    Hougang New Town;SG;;Asia/Singapore;
    Baton Rouge;US;Louisiana;America/Chicago;
    Criciúma;BR;;America/Sao_Paulo;
    Sosnowiec;PL;;Europe/Warsaw;
    Diez de Octubre;CU;;America/Havana;
    Turkistan;KZ;;Asia/Almaty;
    Klerksdorp;ZA;;Africa/Johannesburg;
    Upper West Side;US;New York;America/New_York;
    Staryy Oskol;RU;;Europe/Moscow;
    Ageo;JP;;Asia/Tokyo;
    Gusau;NG;;Africa/Lagos;
    Neue Neustadt;DE;;Europe/Berlin;
    Kamyanske;UA;;Europe/Kyiv;
    Radom;PL;;Europe/Warsaw;
    Paya Terubong;MY;;Asia/Kuala_Lumpur;
    Richmond;US;Virginia;America/New_York;
    Điện Bàn;VN;;Asia/Ho_Chi_Minh;gjien ban
    Chang-hua;TW;;Asia/Taipei;
    Changhua;TW;;Asia/Taipei;
    Takarazuka;JP;;Asia/Tokyo;
    Nzérékoré;GN;;Africa/Conakry;
    Regina;CA;Saskatchewan;America/Regina;
    Cà Mau;VN;;Asia/Ho_Chi_Minh;
    Shrīrāmpur;IN;;Asia/Kolkata;
    Fendou;CN;;Asia/Shanghai;
    Pangkalpinang;ID;;Asia/Jakarta;
    Huanggang;CN;;Asia/Shanghai;
    Quthbullapur;IN;;Asia/Kolkata;
    Mubi;NG;;Africa/Lagos;
    Varāmīn;IR;;Asia/Tehran;
    Sector 1;RO;;Europe/Bucharest;
    Batu;ID;;Asia/Jakarta;
    Somerset West;ZA;;Africa/Johannesburg;
    Luton;GB;;Europe/London;
    Ternopil;UA;;Europe/Kyiv;
    Bitung;ID;;Asia/Makassar;
    Mymensingh;BD;;Asia/Dhaka;
    Blagoveshchensk;RU;;Asia/Yakutsk;
    Nadiād;IN;;Asia/Kolkata;
    Kumba;CM;;Africa/Douala;
    Košice;SK;;Europe/Bratislava;
    Kremenchuk;UA;;Europe/Kyiv;
    Jingling;CN;;Asia/Shanghai;
    Nāgercoil;IN;;Asia/Kolkata;
    Sucre;BO;;America/La_Paz;chuqichaka,ciudad sucre,ijoloti sukre,sre,sik,soukre,sucre toertenelmi ovarosa,sucre tortenelmi ovarosa,sukre,sukreh,sukri,sukro,su ke lei,su ker,sukare,sukeule,sukure,swkrh,swkry,swqrh
    Mutare;ZW;;Africa/Harare;
    Ōta;JP;;Asia/Tokyo;
    Karāwalnagar;IN;;Asia/Kolkata;
    Puerto Vallarta;MX;;America/Mexico_City;
    Minamirinkan;JP;;Asia/Tokyo;
    Cork;IE;;Europe/Dublin;
    Atsugi;JP;;Asia/Tokyo;
    Heihe;CN;;Asia/Shanghai;
    Mango;IN;;Asia/Kolkata;
    Sinop;BR;;America/Cuiaba;
    Paramaribo;SR;;America/Paramaribo;pbm,paramaribas,paramarimpo,paramaryba,ba la ma li bo,baramarybw,pa la ma li bo,pa rama ri bo,palamalibo,paramaripo,paramarybw,prmrybw
    Klungkung;ID;;Asia/Makassar;
    Narayanganj;BD;;Asia/Dhaka;
    NIA Valencia;PH;;Asia/Manila;
    Tongchuanshi;CN;;Asia/Shanghai;
    Concepción;CL;;America/Santiago;
    Ramadi;IQ;;Asia/Baghdad;
    Paradise;US;Nevada;America/Los_Angeles;
    Tacoma;US;Washington;America/Los_Angeles;
    Mainz;DE;;Europe/Berlin;
    Velikiy Novgorod;RU;;Europe/Moscow;
    Sungai Buloh;MY;;Asia/Kuala_Lumpur;
    Puerto Princesa;PH;;Asia/Manila;
    Palhoça;BR;;America/Sao_Paulo;
    Xintai;CN;;Asia/Shanghai;
    El Tigre;VE;;America/Caracas;
    Sandton;ZA;;Africa/Johannesburg;
    Haeju;KP;;Asia/Pyongyang;
    Formosa;AR;;America/Argentina/Cordoba;
    Ikire;NG;;Africa/Lagos;
    Jiexiu;CN;;Asia/Shanghai;
    La Ceiba;HN;;America/Tegucigalpa;
    Tilburg;NL;;Europe/Amsterdam;
    Ba Dinh;VN;;Asia/Bangkok;
    Murwāra;IN;;Asia/Kolkata;
    Moshi;TZ;;Africa/Dar_es_Salaam;
    Kanchipuram;IN;;Asia/Kolkata;
    Sousse;TN;;Africa/Tunis;
    Tuluá;CO;;America/Bogota;
    Soyo;AO;;Africa/Luanda;
    Sóc Trăng;VN;;Asia/Ho_Chi_Minh;
    Kankan;GN;;Africa/Conakry;
    Shakhty;RU;;Europe/Moscow;
    Mbarara;UG;;Africa/Kampala;
    Luziânia;BR;;America/Sao_Paulo;
    Olongapo;PH;;Asia/Manila;
    Ibarra;EC;;America/Guayaquil;
    Banja Luka;BA;;Europe/Sarajevo;
    Rufisque est;SN;;Africa/Dakar;
    Neyshābūr;IR;;Asia/Tehran;
    Sāveh;IR;;Asia/Tehran;
    Wuxue;CN;;Asia/Shanghai;
    Chí Linh;VN;;Asia/Ho_Chi_Minh;
    Campeche;MX;;America/Merida;
    Quận Ba;VN;;Asia/Ho_Chi_Minh;
    Singrauli;IN;;Asia/Kolkata;
    Fuencarral-El Pardo;ES;;Europe/Madrid;
    Shevchenkivskyi;UA;;Europe/Kyiv;
    Mirzāpur;IN;;Asia/Kolkata;
    Oviedo;ES;;Europe/Madrid;
    Bandar Seri Alam;MY;;Asia/Kuala_Lumpur;
    Sorong;ID;;Asia/Jayapura;
    Messina;IT;;Europe/Rome;
    Dehiwala-Mount Lavinia;LK;;Asia/Colombo;
    Kropyvnytskyi;UA;;Europe/Kyiv;
    Kharagpur;IN;;Asia/Kolkata;
    Kabinda;CD;;Africa/Lubumbashi;
    Jacobabad;PK;;Asia/Karachi;
    Tunduma;TZ;;Africa/Dar_es_Salaam;
    Binangonan;PH;;Asia/Manila;
    Oberhausen;DE;;Europe/Berlin;
    Chon Buri;TH;;Asia/Bangkok;
    Santa Luzia;BR;;America/Sao_Paulo;
    Prokop’yevsk;RU;;Asia/Novokuznetsk;
    Samambaia;BR;;America/Sao_Paulo;
    Erfurt;DE;;Europe/Berlin;
    Esmeraldas;EC;;America/Guayaquil;
    Terrassa;ES;;Europe/Madrid;
    Barking;GB;;Europe/London;
    Wuhai;CN;;Asia/Shanghai;
    Valparaíso de Goiás;BR;;America/Sao_Paulo;
    Khuzdar;PK;;Asia/Karachi;
    Koutiala;ML;;Africa/Bamako;
    Eluru;IN;;Asia/Kolkata;
    Rāniganj;IN;;Asia/Kolkata;
    San Pedro de Macorís;DO;;America/Santo_Domingo;
    Galaţi;RO;;Europe/Bucharest;
    Badalona;ES;;Europe/Madrid;
    Mokotów;PL;;Europe/Warsaw;
    Taiping;MY;;Asia/Kuala_Lumpur;
    Yintai;CN;;Asia/Shanghai;
    Yamuna Nagar;IN;;Asia/Kolkata;
    Cabo de Santo Agostinho;BR;;America/Recife;
    Arakawa;JP;;Asia/Tokyo;
    Jamaica;US;New York;America/New_York;
    Buenavista;MX;;America/Mexico_City;
    Gilgit;PK;;Asia/Karachi;
    Rybinsk;RU;;Europe/Moscow;
    Santa Rosa;PH;;Asia/Manila;
    Sobral;BR;;America/Fortaleza;
    Trondheim;NO;;Europe/Oslo;
    Raurkela Industrial Township;IN;;Asia/Kolkata;
    Porlamar;VE;;America/Caracas;
    San Bernardino;US;California;America/Los_Angeles;
    Ciudad Acuña;MX;;America/Matamoros;
    Oulu;FI;;Europe/Helsinki;
    Bidar;IN;;Asia/Kolkata;
    Vykhino-Zhulebino;RU;;Europe/Moscow;
    Lutsk;UA;;Europe/Kyiv;
    La Ceiba;HN;;America/Tegucigalpa;
    San Cristóbal de las Casas;MX;;America/Merida;
    Zelenograd;RU;;Europe/Moscow;
    Archway;GB;;Europe/London;
    Wangsa Maju;MY;;Asia/Kuala_Lumpur;
    Salt Lake City;US;Utah;America/Denver;
    Biysk;RU;;Asia/Barnaul;
    Novi Sad;RS;;Europe/Belgrade;
    Jinzhou;CN;;Asia/Shanghai;
    Jiutepec;MX;;America/Mexico_City;
    Longgang;CN;;Asia/Shanghai;
    Monclova;MX;;America/Monterrey;
    Tân An;VN;;Asia/Ho_Chi_Minh;
    Ma On Shan;HK;;Asia/Hong_Kong;
    Commonwealth;PH;;Asia/Manila;
    Huntsville;US;Alabama;America/Chicago;
    Jabaquara;BR;;America/Sao_Paulo;
    Ziguinchor;SN;;Africa/Dakar;
    Passo Fundo;BR;;America/Sao_Paulo;
    Kŭlob;TJ;;Asia/Dushanbe;
    Citeureup;ID;;Asia/Jakarta;
    Centralniy;RU;;Europe/Moscow;
    Sa Dec;VN;;Asia/Ho_Chi_Minh;
    Kure;JP;;Asia/Tokyo;
    Shagamu;NG;;Africa/Lagos;
    Linz;AT;;Europe/Vienna;
    Khouribga;MA;;Africa/Casablanca;
    Yingtan;CN;;Asia/Shanghai;
    Des Moines;US;Iowa;America/Chicago;
    Çiğli;TR;;Europe/Istanbul;
    Marcory;CI;;Africa/Abidjan;
    Gojra;PK;;Asia/Karachi;
    Cartagena;ES;;Europe/Madrid;
    Quevedo;EC;;America/Guayaquil;
    Oakville;CA;Ontario;America/Toronto;
    Pasuruan;ID;;Asia/Jakarta;
    Naz̧arābād;IR;;Asia/Tehran;
    Munger;IN;;Asia/Kolkata;
    Xilin Hot;CN;;Asia/Shanghai;
    Jerez de la Frontera;ES;;Europe/Madrid;
    El Jadida;MA;;Africa/Casablanca;
    Zitong;CN;;Asia/Shanghai;
    Loa Janan;ID;;Asia/Makassar;
    Târgu Mureş;RO;;Europe/Bucharest;
    Fontana;US;California;America/Los_Angeles;
    Zhubei;TW;;Asia/Taipei;
    Rancagua;CL;;America/Santiago;
    Mallawī;EG;;Africa/Cairo;
    Cape Coast;GH;;Africa/Accra;
    Bukit Mertajam;MY;;Asia/Kuala_Lumpur;
    Lipa City;PH;;Asia/Manila;
    Lanús;AR;;America/Argentina/Buenos_Aires;
    Lübeck;DE;;Europe/Berlin;luebeck
    Chāndpur;BD;;Asia/Dhaka;
    Luojiang;CN;;Asia/Shanghai;
    Sepang;MY;;Asia/Kuala_Lumpur;
    Cobán;GT;;America/Guatemala;
    Maricá;BR;;America/Sao_Paulo;
    Cao Lãnh;VN;;Asia/Ho_Chi_Minh;
    Isesaki;JP;;Asia/Tokyo;
    Sabadell;ES;;Europe/Madrid;
    Jaraguá;BR;;America/Sao_Paulo;
    Taito;JP;;Asia/Tokyo;
    Nandyāl;IN;;Asia/Kolkata;
    Santa Cruz de Tenerife;ES;;Atlantic/Canary;
    Panchkula;IN;;Asia/Kolkata;
    Modesto;US;California;America/Los_Angeles;
    Panabo;PH;;Asia/Manila;
    Lijiang;CN;;Asia/Shanghai;
    Konibodom;TJ;;Asia/Dushanbe;
    Hailar;CN;;Asia/Shanghai;
    Itaquera;BR;;America/Sao_Paulo;
    Kabankalan;PH;;Asia/Manila;
    Abha;SA;;Asia/Riyadh;
    Burhānpur;IN;;Asia/Kolkata;
    Ternate;ID;;Asia/Jayapura;
    Burgas;BG;;Europe/Sofia;
    Pskov;RU;;Europe/Moscow;
    Morvi;IN;;Asia/Kolkata;
    Daliang;CN;;Asia/Shanghai;
    Quilicura;CL;;America/Santiago;
    Beni Mellal;MA;;Africa/Casablanca;
    Ashuganj City;BD;;Asia/Dhaka;
    Sidi Bel Abbes;DZ;;Africa/Algiers;
    Arroyo Naranjo;CU;;America/Havana;
    Kostanay;KZ;;Asia/Qostanay;
    Richmond;CA;British Columbia;America/Vancouver;
    Rochester;US;New York;America/New_York;
    Banjar;ID;;Asia/Jakarta;
    Novi Beograd;RS;;Europe/Belgrade;
    Kanggye;KP;;Asia/Pyongyang;
    Chungju;KR;;Asia/Seoul;
    Anand;IN;;Asia/Kolkata;
    São Leopoldo;BR;;America/Sao_Paulo;
    Bade;TW;;Asia/Taipei;
    Oruro;BO;;America/La_Paz;
    Bachuan;CN;;Asia/Shanghai;
    La Romana;DO;;America/Santo_Domingo;
    Araçatuba;BR;;America/Sao_Paulo;
    Shashamane;ET;;Africa/Addis_Ababa;
    Hangu;CN;;Asia/Shanghai;
    Ongole;IN;;Asia/Kolkata;
    Pamplona;ES;;Europe/Madrid;
    Maryvale;US;Arizona;America/Phoenix;
    Gangneung;KR;;Asia/Seoul;
    Portsmouth;GB;;Europe/London;
    Gandajika;CD;;Africa/Lubumbashi;
    Gunan;CN;;Asia/Shanghai;
    Phan Rang-Tháp Chàm;VN;;Asia/Ho_Chi_Minh;
    Ciputat;ID;;Asia/Jakarta;
    Arlington;US;Virginia;America/New_York;
    Bishoftu;ET;;Africa/Addis_Ababa;
    Nishi-Tokyo-shi;JP;;Asia/Tokyo;
    Changam-ch’on;KP;;Asia/Pyongyang;
    Bila Tserkva;UA;;Europe/Kyiv;
    Oxnard;US;California;America/Los_Angeles;
    Ciampea;ID;;Asia/Jakarta;
    Hurghada;EG;;Africa/Cairo;
    Móstoles;ES;;Europe/Madrid;
    Columbus;US;Georgia;America/New_York;
    Mantilla;CU;;America/Havana;
    Dosquebradas;CO;;America/Bogota;
    Toledo;PH;;Asia/Manila;
    Turku;FI;;Europe/Helsinki;
    Worcester;US;Massachusetts;America/New_York;
    Pagadian;PH;;Asia/Manila;
    Epworth;ZW;;Africa/Harare;
    San Felipe;VE;;America/Caracas;
    Dinajpur;BD;;Asia/Dhaka;
    Hosapete;IN;;Asia/Kolkata;
    Việt Yên;VN;;Asia/Ho_Chi_Minh;
    Ifakara;TZ;;Africa/Dar_es_Salaam;
    Sumbe;AO;;Africa/Luanda;
    Ségou;ML;;Africa/Bamako;
    Kon Tum;VN;;Asia/Ho_Chi_Minh;
    Latacunga;EC;;America/Guayaquil;
    Nāngloi Jāt;IN;;Asia/Kolkata;
    Kishiwada;JP;;Asia/Tokyo;
    Yunjinghong;CN;;Asia/Shanghai;
    Mdantsane;ZA;;Africa/Johannesburg;
    Bobruysk;BY;;Europe/Minsk;
    Gorontalo;ID;;Asia/Makassar;
    Itaim Paulista;BR;;America/Sao_Paulo;
    Qā’em Shahr;IR;;Asia/Tehran;
    Shikarpur;PK;;Asia/Karachi;
    Gongheyong;CN;;Asia/Shanghai;
    Dhangaḍhi̇̄;NP;;Asia/Kathmandu;
    Nanchuan;CN;;Asia/Shanghai;
    Córdoba;MX;;America/Mexico_City;
    Bishan;CN;;Asia/Shanghai;
    Biskra;DZ;;Africa/Algiers;
    Xizhi;TW;;Asia/Taipei;
    Yanghang;CN;;Asia/Shanghai;
    Gaoping;CN;;Asia/Shanghai;
    Mpanda;TZ;;Africa/Dar_es_Salaam;
    Trieste;IT;;Europe/Rome;
    Moreno Valley;US;California;America/Los_Angeles;
    Secunderabad;IN;;Asia/Kolkata;
    Punggol;SG;;Asia/Singapore;
    Sodo;ET;;Africa/Addis_Ababa;
    Nossa Senhora do Socorro;BR;;America/Maceio;
    Zliten;LY;;Africa/Tripoli;
    Padua;IT;;Europe/Rome;
    Karnaphuli;BD;;Asia/Dhaka;
    Las Tunas;CU;;America/Havana;
    Matsue;JP;;Asia/Tokyo;
    Bayamón;PR;;America/Puerto_Rico;
    Gimpo-si;KR;;Asia/Seoul;
    Lauro de Freitas;BR;;America/Bahia;
    Deoghar;IN;;Asia/Kolkata;
    Fianarantsoa;MG;;Indian/Antananarivo;
    Vasyl'evsky Ostrov;RU;;Europe/Moscow;
    Atsiaman;GH;;Africa/Accra;
    Bandundu Province;CD;;Africa/Kinshasa;
    Osmaniye;TR;;Europe/Istanbul;
    Bābol;IR;;Asia/Tehran;
    Cabo San Lucas;MX;;America/Mazatlan;
    Little Rock;US;Arkansas;America/Chicago;
    Çorlu;TR;;Europe/Istanbul;
    Madiun;ID;;Asia/Jakarta;
    Iringa;TZ;;Africa/Dar_es_Salaam;
    Debrecen;HU;;Europe/Budapest;
    Chāpra;IN;;Asia/Kolkata;
    Motijheel;BD;;Asia/Dhaka;
    Barishal;BD;;Asia/Dhaka;
    Richmond Hill;CA;Ontario;America/Toronto;
    Fayetteville;US;North Carolina;America/New_York;
    Al Khums;LY;;Africa/Tripoli;
    Huntington Beach;US;California;America/Los_Angeles;
    Favoriten;AT;;Europe/Vienna;
    Koronadal;PH;;Asia/Manila;
    Geneva;CH;;Europe/Zurich;
    Tallahassee;US;Florida;America/New_York;
    Swindon;GB;;Europe/London;
    Njeru;UG;;Africa/Kampala;
    Rengasdengklok;ID;;Asia/Jakarta;
    Rio Claro;BR;;America/Sao_Paulo;
    Cajamarca;PE;;America/Lima;
    Townsville;AU;Queensland;Australia/Brisbane;
    Thanh Khê;VN;;Asia/Ho_Chi_Minh;
    La Pintana;CL;;America/Santiago;
    Daşoguz;TM;;Asia/Ashgabat;
    Yonkers;US;New York;America/New_York;
    Nawābganj;BD;;Asia/Dhaka;
    Glendale;US;California;America/Los_Angeles;
    Dadu;PK;;Asia/Karachi;
    Arba Minch;ET;;Africa/Addis_Ababa;
    Petropavl;KZ;;Asia/Almaty;
    Lhokseumawe;ID;;Asia/Jakarta;
    Cypress;US;Texas;America/Chicago;
    Khandwa;IN;;Asia/Kolkata;
    Aurora;US;Illinois;America/Chicago;
    Puri;IN;;Asia/Kolkata;
    Morena;IN;;Asia/Kolkata;
    Nicosia;CY;;Asia/Nicosia;an leafcois,lefkosa,lefkosha,lefkosia,lefkosian,leucosia,nic,nekoseje,nicosea,nicosie,nicusia,nikasija,nikosi,nikosia,nikosie,nikosii,nikosij,nikosija,nikosija osh,nikosiya,nikozi,nikozia,nikozija,nikozio,nikozja,niqusya,ni ke xi ya,ni kho seiy,nikkeasya,nikkociya,nikojya,nikoshia,nykwsya,nykwzya,nyqwsya,nyqwsyh
    Brescia;IT;;Europe/Rome;
    Nasimshahr;IR;;Asia/Tehran;
    Nasīm Shahr;IR;;Asia/Tehran;
    Ugep;NG;;Africa/Lagos;
    Kamina;CD;;Africa/Lubumbashi;
    Yanbu;SA;;Asia/Riyadh;
    Nagareyama;JP;;Asia/Tokyo;
    Charleroi;BE;;Europe/Brussels;
    Lạng Sơn;VN;;Asia/Bangkok;
    Talhar;PK;;Asia/Karachi;
    Salé Al Jadida;MA;;Africa/Casablanca;
    Bandar Sunway;MY;;Asia/Kuala_Lumpur;
    Qadirpur Ran;PK;;Asia/Karachi;
    Dajal;PK;;Asia/Karachi;
    Chakwama;NG;;Africa/Lagos;
    Gyānpur;IN;;Asia/Kolkata;
    Bandar Utama;MY;;Asia/Kuala_Lumpur;
    Bukit Jalil;MY;;Asia/Kuala_Lumpur;
    Nyingchi;CN;;Asia/Shanghai;
    Sumedang;ID;;Asia/Jakarta;
    Yuen Long San Hui;HK;;Asia/Hong_Kong;
    Yuen Long;HK;;Asia/Hong_Kong;
    Az Zāwīyah;LY;;Africa/Tripoli;
    São José;BR;;America/Sao_Paulo;
    Severnyy;RU;;Europe/Moscow;
    El Dibir;SO;;Africa/Mogadishu;
    Beiliu;CN;;Asia/Shanghai;
    Sirjan;IR;;Asia/Tehran;
    Iquique;CL;;America/Santiago;
    Thuận Thanh;VN;;Asia/Bangkok;
    Balakovo;RU;;Europe/Saratov;
    Armavir;RU;;Europe/Moscow;
    Jaraguá do Sul;BR;;America/Sao_Paulo;
    Yachiyo;JP;;Asia/Tokyo;
    Saidpur;BD;;Asia/Dhaka;
    Quận Bốn;VN;;Asia/Ho_Chi_Minh;
    Arīsh;EG;;Africa/Cairo;
    Rawang;MY;;Asia/Kuala_Lumpur;
    Dudley;GB;;Europe/London;
    Mushin;NG;;Africa/Lagos;
    Yuzhno-Sakhalinsk;RU;;Asia/Sakhalin;
    Hagen;DE;;Europe/Berlin;
    Salatiga;ID;;Asia/Jakarta;
    Rio Grande;BR;;America/Sao_Paulo;
    Guacara;VE;;America/Caracas;
    Khūy;IR;;Asia/Tehran;
    Gliwice;PL;;Europe/Warsaw;
    Changji;CN;;Asia/Shanghai;
    Kodaira;JP;;Asia/Tokyo;
    Plano Piloto;BR;;America/Sao_Paulo;
    Amarillo;US;Texas;America/Chicago;
    Bulandshahr;IN;;Asia/Kolkata;
    Lusail;QA;;Asia/Qatar;
    Aberdeen;GB;;Europe/London;
    Taranto;IT;;Europe/Rome;
    Capiatá;PY;;America/Asuncion;
    Zango;AO;;Africa/Luanda;
    Duyun;CN;;Asia/Shanghai;
    Naivasha;KE;;Africa/Nairobi;
    Kaiyuan;CN;;Asia/Shanghai;
    Cachoeiro de Itapemirim;BR;;America/Sao_Paulo;
    Rzeszów;PL;;Europe/Warsaw;
    Lengshuijiang;CN;;Asia/Shanghai;
    Rostock;DE;;Europe/Berlin;
    Parma;IT;;Europe/Rome;
    Sibu;MY;;Asia/Kuching;
    Arnavutköy;TR;;Europe/Istanbul;arnavutkoey
    Itami;JP;;Asia/Tokyo;
    Mentougou;CN;;Asia/Shanghai;
    Bhind;IN;;Asia/Kolkata;
    Akron;US;Ohio;America/New_York;
    Talca;CL;;America/Santiago;
    Kassel;DE;;Europe/Berlin;
    Ciudad Madero;MX;;America/Monterrey;
    Sawangan;ID;;Asia/Jakarta;
    Gemena;CD;;Africa/Kinshasa;
    Bhālswa Jahangirpur;IN;;Asia/Kolkata;
    Lushui;CN;;Asia/Shanghai;
    Bīrjand;IR;;Asia/Tehran;
    Toruń;PL;;Europe/Warsaw;
    Almería;ES;;Europe/Madrid;
    Jijiang;CN;;Asia/Shanghai;
    Ahmadpur East;PK;;Asia/Karachi;
    Huánuco;PE;;America/Lima;
    Higashihiroshima;JP;;Asia/Tokyo;
    İzmit;TR;;Europe/Istanbul;
    Reims;FR;;Europe/Paris;
    Hanfeng;CN;;Asia/Shanghai;
    Vancouver;US;Washington;America/Los_Angeles;
    Birmingham;US;Alabama;America/Chicago;
    Itabuna;BR;;America/Bahia;
    Laayoune;EH;;Africa/El_Aaiun;
    Khammam;IN;;Asia/Kolkata;
    Middelburg;ZA;;Africa/Johannesburg;
    Icheon-si;KR;;Asia/Seoul;
    Khirdalan;AZ;;Asia/Baku;
    Phra Pradaeng;TH;;Asia/Bangkok;
    Moundou;TD;;Africa/Ndjamena;
    Sambhal;IN;;Asia/Kolkata;
    Bhiwāni;IN;;Asia/Kolkata;
    Engels;RU;;Europe/Saratov;
    Ciudad Lázaro Cárdenas;MX;;America/Mexico_City;
    Mocuba;MZ;;Africa/Maputo;
    Hetauda;NP;;Asia/Kathmandu;
    Durrës;AL;;Europe/Tirane;
    Fengcheng;CN;;Asia/Shanghai;
    Suzuka;JP;;Asia/Tokyo;
    Hub;PK;;Asia/Karachi;
    La Plata;AR;;America/Argentina/Buenos_Aires;
    Janakpur;NP;;Asia/Kathmandu;
    Kamirenjaku;JP;;Asia/Tokyo;
    Panvel;IN;;Asia/Kolkata;
    Peicheng;CN;;Asia/Shanghai;
    Maharagama;LK;;Asia/Colombo;
    Montgomery;US;Alabama;America/Chicago;
    Liège;BE;;Europe/Brussels;
    Kumagaya;JP;;Asia/Tokyo;
    Guri-si;KR;;Asia/Seoul;
    Ambāla;IN;;Asia/Kolkata;
    Grand Rapids;US;Michigan;America/Detroit;
    Prato;IT;;Europe/Rome;
    Kumarapalayam;IN;;Asia/Kolkata;
    Butwāl;NP;;Asia/Kathmandu;
    Dhirkot;PK;;Asia/Karachi;
    Kayes;ML;;Africa/Bamako;
    Bontang;ID;;Asia/Makassar;
    Kafr ash Shaykh;EG;;Africa/Cairo;
    Tébessa;DZ;;Africa/Algiers;
    Kuala Kubu Baharu;MY;;Asia/Kuala_Lumpur;
    Karuri;KE;;Africa/Nairobi;
    Karuri;KE;;Africa/Nairobi;
    Manéah;GN;;Africa/Conakry;
    Severodvinsk;RU;;Europe/Moscow;
    Kowloon City Centre;HK;;Asia/Hong_Kong;
    Matuga;KE;;Africa/Nairobi;
    Düzce;TR;;Europe/Istanbul;duezce
    Nnewi;NG;;Africa/Lagos;
    Yamaguchi;JP;;Asia/Tokyo;
    Alcalá de Henares;ES;;Europe/Madrid;
    Başakşehir;TR;;Europe/Istanbul;
    Ezhou;CN;;Asia/Shanghai;
    Zhengding;CN;;Asia/Shanghai;
    Būkān;IR;;Asia/Tehran;
    Taguatinga;BR;;America/Sao_Paulo;
    Braga;PT;;Europe/Lisbon;
    Garhi Khairo;PK;;Asia/Karachi;
    Luanshya;ZM;;Africa/Lusaka;
    Padalarang;ID;;Asia/Jakarta;
    Bang Khae;TH;;Asia/Bangkok;
    Bago City;PH;;Asia/Manila;
    Yongchuan;CN;;Asia/Shanghai;
    Uji;JP;;Asia/Tokyo;
    Machilīpatnam;IN;;Asia/Kolkata;
    Hepu;CN;;Asia/Shanghai;
    Aihui;CN;;Asia/Shanghai;
    Hyesan;KP;;Asia/Pyongyang;
    Bayamo;CU;;America/Havana;
    Kielce;PL;;Europe/Warsaw;
    Pār Naogaon;BD;;Asia/Dhaka;
    Fuding;CN;;Asia/Shanghai;
    Castanhal;BR;;America/Belem;
    Cidade Tiradentes;BR;;America/Sao_Paulo;
    Zabrze;PL;;Europe/Warsaw;
    Hamilton;NZ;;Pacific/Auckland;
    Bojnūrd;IR;;Asia/Tehran;
    Surulere;NG;;Africa/Lagos;
    Humen;CN;;Asia/Shanghai;
    H̱olon;IL;;Asia/Jerusalem;
    Benfica;AO;;Africa/Luanda;
    Hat Yai;TH;;Asia/Bangkok;
    Haicheng;CN;;Asia/Shanghai;
    Curug;ID;;Asia/Jakarta;
    Barrancabermeja;CO;;America/Bogota;
    Zlatoust;RU;;Asia/Yekaterinburg;
    Angren;UZ;;Asia/Tashkent;
    Mukono;UG;;Africa/Kampala;
    Ciudad del Carmen;MX;;America/Merida;
    Khairpur Mir’s;PK;;Asia/Karachi;
    Business Bay;AE;;Asia/Dubai;
    Khujand;TJ;;Asia/Dushanbe;
    Peoria;US;Arizona;America/Phoenix;
    Ashaiman;GH;;Africa/Accra;
    Tanjungbalai;ID;;Asia/Jakarta;
    Providence;US;Rhode Island;America/New_York;
    Mahesāna;IN;;Asia/Kolkata;
    Knoxville;US;Tennessee;America/New_York;
    Rangel;AO;;Africa/Luanda;
    Fuenlabrada;ES;;Europe/Madrid;
    Hino;JP;;Asia/Tokyo;
    Jhelum;PK;;Asia/Karachi;
    Mahbūbnagar;IN;;Asia/Kolkata;
    Beipiao;CN;;Asia/Shanghai;
    Pak Kret;TH;;Asia/Bangkok;
    Cẩm Phả;VN;;Asia/Bangkok;
    Al Fallūjah;IQ;;Asia/Baghdad;
    Pravyi Bereh;UA;;Europe/Kyiv;
    Jinshanlu;CN;;Asia/Shanghai;
    Ise-Ekiti;NG;;Africa/Lagos;
    Nova Friburgo;BR;;America/Sao_Paulo;
    Guarapuava;BR;;America/Sao_Paulo;
    Kofu;JP;;Asia/Tokyo;
    Numazu;JP;;Asia/Tokyo;
    Santa Bárbara d'Oeste;BR;;America/Sao_Paulo;
    Jōetsu;JP;;Asia/Tokyo;
    Planaltina;BR;;America/Sao_Paulo;
    Sunrise Manor;US;Nevada;America/Los_Angeles;
    Sambalpur;IN;;Asia/Kolkata;
    Syzran;RU;;Europe/Samara;
    Danshui;TW;;Asia/Taipei;
    Bytom;PL;;Europe/Warsaw;
    Mwene-Ditu;CD;;Africa/Lubumbashi;
    Ilhéus;BR;;America/Bahia;
    Panalanoy;PH;;Asia/Manila;
    Ciudad de Las Heras;AR;;America/Argentina/Mendoza;
    Guixi;CN;;Asia/Shanghai;
    Odawara;JP;;Asia/Tokyo;
    Labuan Bajo;ID;;Asia/Makassar;
    Anjō;JP;;Asia/Tokyo;
    Boyeros;CU;;America/Havana;
    George;ZA;;Africa/Johannesburg;
    Tottori-shi;JP;;Asia/Tokyo;
    Leganés;ES;;Europe/Madrid;
    Acarigua;VE;;America/Caracas;
    Hosa’ina;ET;;Africa/Addis_Ababa;
    Sai Mai;TH;;Asia/Bangkok;
    Yawnghwe;MM;;Asia/Yangon;
    Mabalacat City;PH;;Asia/Manila;
    Riohacha;CO;;America/Bogota;
    Laizhou;CN;;Asia/Shanghai;
    Pilsen;CZ;;Europe/Prague;
    Grand Prairie;US;Texas;America/Chicago;
    Sorsogon;PH;;Asia/Manila;
    Ait Melloul;MA;;Africa/Casablanca;
    Sutton;GB;;Europe/London;
    Shreveport;US;Louisiana;America/Chicago;
    Choa Chu Kang New Town;SG;;Asia/Singapore;
    Getafe;ES;;Europe/Madrid;
    Quận Năm;VN;;Asia/Ho_Chi_Minh;
    Bhusawal;IN;;Asia/Kolkata;
    Miraflores;PE;;America/Lima;
    Alvorada;BR;;America/Sao_Paulo;
    Chilpancingo;MX;;America/Mexico_City;
    Donaustadt;AT;;Europe/Vienna;
    Pinar del Río;CU;;America/Havana;
    Huixing;CN;;Asia/Shanghai;
    Kırıkkale;TR;;Europe/Istanbul;kirikkale
    Burlington;CA;Ontario;America/Toronto;
    Pābna;BD;;Asia/Dhaka;
    Brownsville;US;Texas;America/Chicago;
    Changyuan;CN;;Asia/Shanghai;
    Cienfuegos;CU;;America/Havana;
    Beersheba;IL;;Asia/Jerusalem;
    Dixinn;GN;;Africa/Conakry;
    El Oued;DZ;;Africa/Algiers;
    Overland Park;US;Kansas;America/Chicago;
    Raebareli;IN;;Asia/Kolkata;
    Shangri-La;CN;;Asia/Shanghai;
    Springs;ZA;;Africa/Johannesburg;
    Newport News;US;Virginia;America/New_York;
    Yangcheng;CN;;Asia/Shanghai;
    Mopti;ML;;Africa/Bamako;
    Khuraybat as Sūq;JO;;Asia/Amman;
    Zawiya;LY;;Africa/Tripoli;
    Zamora de Hidalgo;MX;;America/Mexico_City;
    Haridwar;IN;;Asia/Kolkata;
    Ad-Damazin;SD;;Africa/Khartoum;
    Dunhuang;CN;;Asia/Shanghai;
    Jing’an;CN;;Asia/Shanghai;
    Le Havre;FR;;Europe/Paris;
    Verhunskyi;UA;;Europe/Kyiv;
    Phusro;IN;;Asia/Kolkata;
    Donostia / San Sebastián;ES;;Europe/Madrid;san sebastian
    Poza Rica de Hidalgo;MX;;America/Mexico_City;
    Bilbeis;EG;;Africa/Cairo;
    Roxas City;PH;;Asia/Manila;
    Paris 20 Ménilmontant;FR;;Europe/Paris;
    Kütahya;TR;;Europe/Istanbul;kuetahya
    Palopo;ID;;Asia/Makassar;
    Potsdam;DE;;Europe/Berlin;
    Modena;IT;;Europe/Rome;
    Bolu;TR;;Europe/Istanbul;
    Sopāra;IN;;Asia/Kolkata;
    Toyokawa;JP;;Asia/Tokyo;
    Adoni;IN;;Asia/Kolkata;
    Izumi;JP;;Asia/Tokyo;
    Santa Anita - Los Ficus;PE;;America/Lima;
    Paltan;BD;;Asia/Dhaka;
    Ivory Park;ZA;;Africa/Johannesburg;
    Al Qāmishlī;SY;;Asia/Damascus;
    Abakan;RU;;Asia/Krasnoyarsk;
    Pemalang;ID;;Asia/Jakarta;
    Breda;NL;;Europe/Amsterdam;
    Langsa;ID;;Asia/Jakarta;
    Vĩnh Châu;VN;;Asia/Ho_Chi_Minh;
    Baishan;CN;;Asia/Shanghai;
    Sūjāngarh;IN;;Asia/Kolkata;
    Linhares;BR;;America/Sao_Paulo;
    Castelló de la Plana;ES;;Europe/Madrid;
    Tachikawa;JP;;Asia/Tokyo;
    Cergy-Pontoise;FR;;Europe/Paris;
    Unaizah;SA;;Asia/Riyadh;
    Mobile;US;Alabama;America/Chicago;
    St Helens;GB;;Europe/London;
    Fort Lauderdale;US;Florida;America/New_York;
    Lembang;ID;;Asia/Jakarta;
    Paris 18 Buttes-Montmartre;FR;;Europe/Paris;
    Sants-Montjuïc;ES;;Europe/Madrid;
    Oradea;RO;;Europe/Bucharest;
    Araguaína;BR;;America/Araguaina;
    Saarbrücken;DE;;Europe/Berlin;saarbruecken
    Bunda;TZ;;Africa/Dar_es_Salaam;
    Skikda;DZ;;Africa/Algiers;
    Tirmiz;UZ;;Asia/Samarkand;
    Singosari;ID;;Asia/Jakarta;
    Porto Seguro;BR;;America/Bahia;
    Cúa;VE;;America/Caracas;
    Sirsa;IN;;Asia/Kolkata;
    Kamensk-Ural’skiy;RU;;Asia/Yekaterinburg;
    Cidade Dutra;BR;;America/Sao_Paulo;
    Reggio Calabria;IT;;Europe/Rome;
    Dinapur Nizamat;IN;;Asia/Kolkata;
    Santa Clarita;US;California;America/Los_Angeles;
    Carletonville;ZA;;Africa/Johannesburg;
    Dubréka;GN;;Africa/Conakry;
    Metro;ID;;Asia/Jakarta;
    Banhā;EG;;Africa/Cairo;
    Bahraigh;IN;;Asia/Kolkata;
    Ash Shaţrah;IQ;;Asia/Baghdad;
    Quarto Oggiaro;IT;;Europe/Rome;
    Tsing Yi Town;HK;;Asia/Hong_Kong;
    Monywa;MM;;Asia/Yangon;
    Dessalines;HT;;America/Port-au-Prince;
    Mwala;KE;;Africa/Nairobi;
    Kāraikkudi;IN;;Asia/Kolkata;
    Araure;VE;;America/Caracas;
    Barra Mansa;BR;;America/Sao_Paulo;
    Sultan Pur Majra;IN;;Asia/Kolkata;
    Zhenping;CN;;Asia/Shanghai;
    Anda;CN;;Asia/Shanghai;
    Paris 13 Gobelins;FR;;Europe/Paris;
    Petropavlovsk-Kamchatsky;RU;;Asia/Kamchatka;
    Wādī as Sīr;JO;;Asia/Amman;
    Fardīs;IR;;Asia/Tehran;
    Chattanooga;US;Tennessee;America/New_York;
    Guna;IN;;Asia/Kolkata;
    Odense;DK;;Europe/Copenhagen;
    Sacaba;BO;;America/La_Paz;
    Quetzaltenango;GT;;America/Guatemala;
    Gongzhuling;CN;;Asia/Shanghai;
    Chandannagar;IN;;Asia/Kolkata;
    Baharampur;IN;;Asia/Kolkata;
    Ploieşti;RO;;Europe/Bucharest;
    Berazategui;AR;;America/Argentina/Buenos_Aires;
    Shahuwadi;IN;;Asia/Kolkata;
    Madanapalle;IN;;Asia/Kolkata;
    Tangail;BD;;Asia/Dhaka;
    Shulin;TW;;Asia/Taipei;
    Edirne;TR;;Europe/Istanbul;
    Pingwu County;CN;;Asia/Shanghai;
    Kyaukpyu;MM;;Asia/Yangon;
    Phúc Yên;VN;;Asia/Bangkok;
    Yasenevo;RU;;Europe/Moscow;
    Nepean;CA;Ontario;America/Toronto;
    Shivpuri;IN;;Asia/Kolkata;
    Yangju;KR;;Asia/Seoul;
    Borshchahivka;UA;;Europe/Kyiv;
    Praga Południe;PL;;Europe/Warsaw;praga poludnie
    Pirituba;BR;;America/Sao_Paulo;
    Kasama;ZM;;Africa/Lusaka;
    Surendranagar;IN;;Asia/Kolkata;
    Alexandra;ZA;;Africa/Johannesburg;
    Obuase;GH;;Africa/Accra;
    Desnyanskyi;UA;;Europe/Kyiv;
    Novozavodskyi;UA;;Europe/Kyiv;
    Ibirité;BR;;America/Sao_Paulo;
    Legaspi;PH;;Asia/Manila;
    Phú Quốc;VN;;Asia/Ho_Chi_Minh;
    Podolsk;RU;;Europe/Moscow;
    Purwakarta;ID;;Asia/Jakarta;
    Jizzax;UZ;;Asia/Samarkand;
    Ferraz de Vasconcelos;BR;;America/Sao_Paulo;
    Thị Trấn Đại Từ;VN;;Asia/Ho_Chi_Minh;thi tran gjai tu
    Ila Orangun;NG;;Africa/Lagos;
    Neyveli;IN;;Asia/Kolkata;
    Angra dos Reis;BR;;America/Sao_Paulo;
    Qianjiang;CN;;Asia/Shanghai;
    Hamm;DE;;Europe/Berlin;
    Si Racha;TH;;Asia/Bangkok;
    Tiaret;DZ;;Africa/Algiers;
    La Rioja;AR;;America/Argentina/La_Rioja;
    Silchar;IN;;Asia/Kolkata;
    Amadora;PT;;Europe/Lisbon;
    Cuautitlán;MX;;America/Mexico_City;
    Ipswich;GB;;Europe/London;
    Toliara;MG;;Indian/Antananarivo;
    Paris 19 Buttes-Chaumont;FR;;Europe/Paris;
    Saki;NG;;Africa/Lagos;
    Chlef;DZ;;Africa/Algiers;
    Fontanar;CU;;America/Havana;
    Seogwipo;KR;;Asia/Seoul;
    Concepcion;PH;;Asia/Manila;
    East Flatbush;US;New York;America/New_York;
    Spring Valley;US;Nevada;America/Los_Angeles;
    Livingstone;ZM;;Africa/Lusaka;
    Potchefstroom;ZA;;Africa/Johannesburg;
    Santa Rosa;US;California;America/Los_Angeles;
    Ciudad Camilo Cienfuegos;CU;;America/Havana;
    Paris 13e Arrondissement;FR;;Europe/Paris;
    Sambizanga;AO;;Africa/Luanda;
    Proddatūr;IN;;Asia/Kolkata;
    Sittwe;MM;;Asia/Yangon;
    Dundo;AO;;Africa/Luanda;
    Basel;CH;;Europe/Zurich;
    Meiktila;MM;;Asia/Yangon;
    Gulu;UG;;Africa/Kampala;
    Nijmegen;NL;;Europe/Amsterdam;
    Idkū;EG;;Africa/Cairo;
    Uppsala;SE;;Europe/Stockholm;
    Hugli;IN;;Asia/Kolkata;
    Hashtsāl;IN;;Asia/Kolkata;
    Bragança Paulista;BR;;America/Sao_Paulo;
    Bet Shemesh;IL;;Asia/Jerusalem;
    Teresópolis;BR;;America/Sao_Paulo;
    San Luis Río Colorado;MX;;America/Hermosillo;
    Santa Ana;SV;;America/El_Salvador;
    Eugene;US;Oregon;America/Los_Angeles;
    Nador;MA;;Africa/Casablanca;
    Al Muharraq;BH;;Asia/Bahrain;
    Bielsko-Biala;PL;;Europe/Warsaw;
    Marsá Maţrūḩ;EG;;Africa/Cairo;
    Almere Stad;NL;;Europe/Amsterdam;
    Burgos;ES;;Europe/Madrid;
    Gijang;KR;;Asia/Seoul;
    Lander;VE;;America/Caracas;
    Saint-Étienne;FR;;Europe/Paris;
    Amroha;IN;;Asia/Kolkata;
    Narashino;JP;;Asia/Tokyo;
    Béjaïa;DZ;;Africa/Algiers;
    Zhenzhou;CN;;Asia/Shanghai;
    Tempe;US;Arizona;America/Phoenix;
    Xindi;CN;;Asia/Shanghai;
    Oceanside;US;California;America/Los_Angeles;
    Bella Vista;DO;;America/Santo_Domingo;
    Fengcheng;CN;;Asia/Shanghai;
    Salem;US;Oregon;America/Los_Angeles;
    Wigan;GB;;Europe/London;
    Garden Grove;US;California;America/Los_Angeles;
    Karaman;TR;;Europe/Istanbul;
    Oshawa;CA;Ontario;America/Toronto;
    Siverek;TR;;Europe/Istanbul;
    Rancho Cucamonga;US;California;America/Los_Angeles;
    Cape Coral;US;Florida;America/New_York;
    Tân Châu;VN;;Asia/Ho_Chi_Minh;
    Teluknaga;ID;;Asia/Jakarta;
    Jiutai;CN;;Asia/Shanghai;
    Chhindwāra;IN;;Asia/Kolkata;
    Itu;BR;;America/Sao_Paulo;
    Senador Canedo;BR;;America/Sao_Paulo;
    Khānaqīn;IQ;;Asia/Baghdad;
    Naga;PH;;Asia/Manila;
    Tomakomai;JP;;Asia/Tokyo;
    Tambaram;IN;;Asia/Kolkata;
    San Miguel de Allende;MX;;America/Mexico_City;
    Cianjur;ID;;Asia/Jakarta;
    Pamulang;ID;;Asia/Jakarta;
    Hitachi;JP;;Asia/Tokyo;
    Timon;BR;;America/Fortaleza;
    Bhetia;IN;;Asia/Kolkata;
    Pathānkot;IN;;Asia/Kolkata;
    Tando Adam;PK;;Asia/Karachi;
    Badlapur;IN;;Asia/Kolkata;
    Cikupa;ID;;Asia/Jakarta;
    Puerto Cabello;VE;;America/Caracas;
    Latkrabang;TH;;Asia/Bangkok;
    Sakura;JP;;Asia/Tokyo;
    Ube;JP;;Asia/Tokyo;
    Daule;EC;;America/Guayaquil;
    Bayjī;IQ;;Asia/Baghdad;
    Cuddalore;IN;;Asia/Kolkata;
    Santander;ES;;Europe/Madrid;
    Tlemcen;DZ;;Africa/Algiers;
    Shimla;IN;;Asia/Kolkata;
    Shāhīn Shahr;IR;;Asia/Tehran;
    Croydon;GB;;Europe/London;
    Myeik;MM;;Asia/Yangon;
    East New York;US;New York;America/New_York;
    Khān Yūnis;PS;;Asia/Gaza;
    Dharān;NP;;Asia/Kathmandu;
    Albacete;ES;;Europe/Madrid;
    Mülheim;DE;;Europe/Berlin;muelheim
    Bata;GQ;;Africa/Malabo;
    Kamakura;JP;;Asia/Tokyo;
    Chicoloapan de Juárez;MX;;America/Mexico_City;
    Gadag-Betageri;IN;;Asia/Kolkata;
    Licheng;CN;;Asia/Shanghai;
    Izumo;JP;;Asia/Tokyo;
    São Caetano do Sul;BR;;America/Sao_Paulo;
    Pindamonhangaba;BR;;America/Sao_Paulo;
    Gadag;IN;;Asia/Kolkata;
    Ongata Rongai;KE;;Africa/Nairobi;
    Lang'ata;KE;;Africa/Nairobi;
    Tunja;CO;;America/Bogota;
    Lages;BR;;America/Sao_Paulo;
    Quillacollo;BO;;America/La_Paz;
    Alcorcón;ES;;Europe/Madrid;
    Gisenyi;RW;;Africa/Kigali;
    Poços de Caldas;BR;;America/Sao_Paulo;
    Isparta;TR;;Europe/Istanbul;
    Warrington;GB;;Europe/London;
    Klaipėda;LT;;Europe/Vilnius;
    Ramat Gan;IL;;Asia/Jerusalem;
    Walsall;GB;;Europe/London;
    Herne;DE;;Europe/Berlin;
    Lyublino;RU;;Europe/Moscow;
    Mansfield;GB;;Europe/London;
    Reggio nell'Emilia;IT;;Europe/Rome;
    Barreiras;BR;;America/Bahia;
    Kēng Tung;MM;;Asia/Yangon;
    Sioux Falls;US;South Dakota;America/Chicago;
    Prizren;XK;;Europe/Belgrade;
    Dongling;CN;;Asia/Shanghai;
    Ungaran;ID;;Asia/Jakarta;
    Urayasu;JP;;Asia/Tokyo;
    Long Khánh;VN;;Asia/Ho_Chi_Minh;
    Dagupan;PH;;Asia/Manila;
    Ontario;US;California;America/Los_Angeles;
    Watthana;TH;;Asia/Bangkok;
    Verāval;IN;;Asia/Kolkata;
    Navsari;IN;;Asia/Kolkata;
    Imabari;JP;;Asia/Tokyo;
    Mansa;ZM;;Africa/Lusaka;
    Fort Collins;US;Colorado;America/Denver;
    Bảo Lộc;VN;;Asia/Ho_Chi_Minh;
    Kulim;MY;;Asia/Kuala_Lumpur;
    Oshodi;NG;;Africa/Lagos;
    Bahadurgarh;IN;;Asia/Kolkata;
    Haldia;IN;;Asia/Kolkata;
    Temirtau;KZ;;Asia/Almaty;
    East Helsinki;FI;;Europe/Helsinki;
    Parnaíba;BR;;America/Fortaleza;
    Carolina;PR;;America/Puerto_Rico;
    Rāiganj;IN;;Asia/Kolkata;
    Malāyer;IR;;Asia/Tehran;
    Springfield;US;Missouri;America/Chicago;
    Sunderland;GB;;Europe/London;
    Takaoka;JP;;Asia/Tokyo;
    Malda;IN;;Asia/Kolkata;
    Baranovichi;BY;;Europe/Minsk;
    Guadalupe;MX;;America/Mexico_City;
    Nishio;JP;;Asia/Tokyo;
    San Luis;AR;;America/Argentina/San_Luis;
    Ouargla;DZ;;Africa/Algiers;
    Olsztyn;PL;;Europe/Warsaw;
    Kipushi;CD;;Africa/Lubumbashi;
    Yuen Long Kau Hui;HK;;Asia/Hong_Kong;
    Jaunpur;IN;;Asia/Kolkata;
    Khlong Sam Wa;TH;;Asia/Bangkok;
    Harburg;DE;;Europe/Berlin;
    Chūō;JP;;Asia/Tokyo;
    Mufulira;ZM;;Africa/Lusaka;
    Deoli;IN;;Asia/Kolkata;
    Jaffna;LK;;Asia/Colombo;
    Arad;RO;;Europe/Bucharest;
    Chetumal;MX;;America/Cancun;
    Bharūch;IN;;Asia/Kolkata;
    Gurúè;MZ;;Africa/Maputo;
    San Miguel;AR;;America/Argentina/Buenos_Aires;
    Hirosaki;JP;;Asia/Tokyo;
    Chalco de Díaz Covarrubias;MX;;America/Mexico_City;
    Toulon;FR;;Europe/Paris;
    Vila Andrade;BR;;America/Sao_Paulo;
    Hoshiārpur;IN;;Asia/Kolkata;
    Calabozo;VE;;America/Caracas;
    Jabālyā;PS;;Asia/Gaza;
    Cuauhtémoc;MX;;America/Chihuahua;
    Araraquara;BR;;America/Sao_Paulo;
    Yopal;CO;;America/Bogota;
    Ituzaingó;AR;;America/Argentina/Cordoba;
    Piranshahr;IR;;Asia/Tehran;
    Mahābād;IR;;Asia/Tehran;
    Florencia;CO;;America/Bogota;
    Tây Hồ;VN;;Asia/Bangkok;
    Moratuwa;LK;;Asia/Colombo;
    Angers;FR;;Europe/Paris;
    Ilford;GB;;Europe/London;
    Hasilpur;PK;;Asia/Karachi;
    Rio das Ostras;BR;;America/Sao_Paulo;
    Horta-Guinardó;ES;;Europe/Madrid;
    Pátra;GR;;Europe/Athens;
    Rutchenkivskyi;UA;;Europe/Kyiv;
    Đồng Xoài;VN;;Asia/Ho_Chi_Minh;gjong xoai
    Jamālpur;BD;;Asia/Dhaka;
    Kushiro;JP;;Asia/Tokyo;
    Berezniki;RU;;Asia/Yekaterinburg;
    Awka;NG;;Africa/Lagos;
    Volgodonsk;RU;;Europe/Moscow;
    Hollywood;US;California;America/Los_Angeles;
    Oyama;JP;;Asia/Tokyo;
    Ijero-Ekiti;NG;;Africa/Lagos;
    Jīnd;IN;;Asia/Kolkata;
    Miass;RU;;Asia/Yekaterinburg;
    Fortechnyi;UA;;Europe/Kyiv;
    Tuguegarao;PH;;Asia/Manila;
    Carúpano;VE;;America/Caracas;
    Kumbakonam;IN;;Asia/Kolkata;
    Plumbon;ID;;Asia/Jakarta;
    Darmstadt;DE;;Europe/Berlin;
    Mary;TM;;Asia/Ashgabat;
    Novocherkassk;RU;;Europe/Moscow;
    Elk Grove;US;California;America/Los_Angeles;
    Reẖovot;IL;;Asia/Jerusalem;
    Ashkelon;IL;;Asia/Jerusalem;
    Mohali;IN;;Asia/Kolkata;
    Sampit;ID;;Asia/Pontianak;
    Clarksville;US;Tennessee;America/Chicago;
    Wan Chai;HK;;Asia/Hong_Kong;
    Linköping;SE;;Europe/Stockholm;linkoeping
    Iwata;JP;;Asia/Tokyo;
    Kamalia;PK;;Asia/Karachi;
    Pembroke Pines;US;Florida;America/New_York;
    Maicao;CO;;America/Bogota;
    Obihiro;JP;;Asia/Tokyo;
    Fatehpur;IN;;Asia/Kolkata;
    Osnabrück;DE;;Europe/Berlin;osnabrueck
    Calama;CL;;America/Santiago;
    Nou Barris;ES;;Europe/Madrid;
    Nepalgunj;NP;;Asia/Kathmandu;
    Comitán;MX;;America/Merida;
    Ocumare del Tuy;VE;;America/Caracas;
    Niiza;JP;;Asia/Tokyo;
    Greater Sudbury;CA;Ontario;America/Toronto;
    Khobar;SA;;Asia/Riyadh;
    Songcheng;CN;;Asia/Shanghai;
    Deer Valley;US;Arizona;America/Phoenix;
    Bang Khun Thian;TH;;Asia/Bangkok;
    Murfreesboro;US;Tennessee;America/Chicago;
    Bushehr;IR;;Asia/Tehran;
    Dar Bouazza;MA;;Africa/Casablanca;
    Tonk;IN;;Asia/Kolkata;
    Saqqez;IR;;Asia/Tehran;
    Béchar;DZ;;Africa/Algiers;
    Tam Kỳ;VN;;Asia/Ho_Chi_Minh;
    Gölbaşı;TR;;Europe/Istanbul;goelbasi
    Francisco Morato;BR;;America/Sao_Paulo;
    Bima;ID;;Asia/Makassar;
    Mu-se;MM;;Asia/Yangon;
    Udupi;IN;;Asia/Kolkata;
    Shahrud;IR;;Asia/Tehran;
    Banjaran;ID;;Asia/Jakarta;
    Thenali;IN;;Asia/Kolkata;
    Mthatha;ZA;;Africa/Johannesburg;
    Hengshan;CN;;Asia/Shanghai;
    Slough;GB;;Europe/London;
    Bocoio;AO;;Africa/Luanda;
    Neukölln;DE;;Europe/Berlin;neukoelln
    Port Saint Lucie;US;Florida;America/New_York;
    Sītāpur;IN;;Asia/Kolkata;
    Alandur;IN;;Asia/Kolkata;
    Zenica;BA;;Europe/Sarajevo;
    Lajeado;BR;;America/Sao_Paulo;
    Solingen;DE;;Europe/Berlin;
    Itapetininga;BR;;America/Sao_Paulo;
    Ðông Hà;VN;;Asia/Bangkok;dong ha
    Corona;US;California;America/Los_Angeles;
    Ḩawallī;KW;;Asia/Kuwait;
    Musoma;TZ;;Africa/Dar_es_Salaam;
    Inisa;NG;;Africa/Lagos;
    Nazran;RU;;Europe/Moscow;
    Ilagan;PH;;Asia/Manila;
    Port-Gentil;GA;;Africa/Libreville;
    Bhadrāvati;IN;;Asia/Kolkata;
    Hadano;JP;;Asia/Tokyo;
    Santana de Parnaíba;BR;;America/Sao_Paulo;
    Piraeus;GR;;Europe/Athens;
    Vapi;IN;;Asia/Kolkata;
    Bournemouth;GB;;Europe/London;
    Pedreira;BR;;America/Sao_Paulo;
    Sidon;LB;;Asia/Beirut;
    Caxias;BR;;America/Fortaleza;
    ‘Ibrī;OM;;Asia/Muscat;
    Jomvu;KE;;Africa/Nairobi;
    Garissa;KE;;Africa/Nairobi;
    Moga;IN;;Asia/Kolkata;
    Peterborough;GB;;Europe/London;
    Piedecuesta;CO;;America/Bogota;
    Tongzhou;CN;;Asia/Shanghai;
    Ludwigshafen am Rhein;DE;;Europe/Berlin;
    Lat Krabang;TH;;Asia/Bangkok;
    Şalālah;OM;;Asia/Muscat;
    Büyükçekmece;TR;;Europe/Istanbul;bueyuekcekmece
    Rāj-Nāndgaon;IN;;Asia/Kolkata;
    Aydın;TR;;Europe/Istanbul;aydin
    Envigado;CO;;America/Bogota;
    Itapecerica da Serra;BR;;America/Sao_Paulo;
    Al-Junaynah;SD;;Africa/Khartoum;
    Anbu;CN;;Asia/Shanghai;
    McKinney;US;Texas;America/Chicago;
    Mostaganem;DZ;;Africa/Algiers;
    Chirchiq;UZ;;Asia/Tashkent;
    Bandar-e Māhshahr;IR;;Asia/Tehran;
    Floridsdorf;AT;;Europe/Vienna;
    Leverkusen;DE;;Europe/Berlin;
    Pandi;PH;;Asia/Manila;
    Capas;PH;;Asia/Manila;
    Ning’er;CN;;Asia/Shanghai;
    Haarlem;NL;;Europe/Amsterdam;
    Arnhem;NL;;Europe/Amsterdam;
    Nkongsamba;CM;;Africa/Douala;
    El Vigía;VE;;America/Caracas;
    Araucária;BR;;America/Sao_Paulo;
    Robertsonpet;IN;;Asia/Kolkata;
    Kitale;KE;;Africa/Nairobi;
    Suleja;NG;;Africa/Lagos;
    Pouso Alegre;BR;;America/Sao_Paulo;
    Taza;MA;;Africa/Casablanca;
    Oxford;GB;;Europe/London;
    Al Maţarīyah;EG;;Africa/Cairo;
    Kunduz;AF;;Asia/Kabul;
    Fengcheng;CN;;Asia/Shanghai;
    Trảng Bàng;VN;;Asia/Ho_Chi_Minh;
    Unnāo;IN;;Asia/Kolkata;
    Hortaleza;ES;;Europe/Madrid;
    N'dalatando;AO;;Africa/Luanda;
    Budaun;IN;;Asia/Kolkata;
    Ōgaki;JP;;Asia/Tokyo;
    Newport;GB;;Europe/London;
    Coquimbo;CL;;America/Santiago;
    Baubau;ID;;Asia/Makassar;
    Đưc Trọng;VN;;Asia/Ho_Chi_Minh;gjuc trong
    Blitar;ID;;Asia/Jakarta;
    Alagoinhas;BR;;America/Bahia;
    KwaDukuza;ZA;;Africa/Johannesburg;
    Miyakonojō;JP;;Asia/Tokyo;
    Madhyamgram;IN;;Asia/Kolkata;
    Lancaster;US;California;America/Los_Angeles;
    Rubtsovsk;RU;;Asia/Barnaul;
    Tacheng;CN;;Asia/Shanghai;
    Kindia;GN;;Africa/Conakry;
    Tauranga;NZ;;Pacific/Auckland;
    Kalemie;CD;;Africa/Lubumbashi;
    Chatuchak;TH;;Asia/Bangkok;
    San Juan de los Morros;VE;;America/Caracas;
    Sayama;JP;;Asia/Tokyo;
    Sullana;PE;;America/Lima;
    's-Hertogenbosch;NL;;Europe/Amsterdam;
    Szeged;HU;;Europe/Budapest;
    Malakal;SS;;Africa/Juba;
    Chittoor;IN;;Asia/Kolkata;
    Toledo;BR;;America/Sao_Paulo;
    Salamanca;MX;;America/Mexico_City;
    Ban Khlong Prawet;TH;;Asia/Bangkok;
    La Gi;VN;;Asia/Ho_Chi_Minh;
    Anderlecht;BE;;Europe/Brussels;
    Mytishchi;RU;;Europe/Moscow;
    Delegación Cuajimalpa de Morelos;MX;;America/Mexico_City;
    Hebron;PS;;Asia/Hebron;
    Camaragibe;BR;;America/Recife;
    Mogi Guaçu;BR;;America/Sao_Paulo;
    Mejicanos;SV;;America/El_Salvador;
    Trà Vinh;VN;;Asia/Ho_Chi_Minh;
    Parepare;ID;;Asia/Makassar;
    Jāmuria;IN;;Asia/Kolkata;
    Koudougou;BF;;Africa/Ouagadougou;
    Nyzhnodniprovsk;UA;;Europe/Kyiv;
    Taunggyi;MM;;Asia/Yangon;
    Dhamār;YE;;Asia/Aden;
    Dubai Investments Park;AE;;Asia/Dubai;
    Uzhhorod;UA;;Europe/Kyiv;
    Ash Sharqāt;IQ;;Asia/Baghdad;
    Dijon;FR;;Europe/Paris;
    Salavat;RU;;Asia/Yekaterinburg;
    Ede;NG;;Africa/Lagos;
    Sukrah;TN;;Africa/Tunis;
    Manzanillo;MX;;America/Mexico_City;
    Jalapa;GT;;America/Guatemala;
    Paech’ŏn-ŭp;KP;;Asia/Pyongyang;
    Cary;US;North Carolina;America/New_York;
    Skudai;MY;;Asia/Kuala_Lumpur;
    Tahoua;NE;;Africa/Niamey;
    Alexandria;US;Virginia;America/New_York;
    Tuxtepec;MX;;America/Mexico_City;
    Puthia;BD;;Asia/Dhaka;
    Newton;CA;British Columbia;America/Vancouver;
    Paris 16 Passy;FR;;Europe/Paris;
    Zhicheng;CN;;Asia/Shanghai;
    Ang Mo Kio New Town;SG;;Asia/Singapore;
    Limuru;KE;;Africa/Nairobi;
    San Miguel del Padrón;CU;;America/Havana;
    Tarija;BO;;America/La_Paz;
    Patos de Minas;BR;;America/Sao_Paulo;
    Oldenburg;DE;;Europe/Berlin;
    Paris 17 Batignolles-Monceau;FR;;Europe/Paris;
    Matsusaka;JP;;Asia/Tokyo;
    Catamarca;AR;;America/Argentina/Catamarca;
    Tochigi;JP;;Asia/Tokyo;
    Khoroshëvo-Mnevniki;RU;;Europe/Moscow;
    Bibirevo;RU;;Europe/Moscow;
    Bordj Bou Arreridj;DZ;;Africa/Algiers;
    Dīla;ET;;Africa/Addis_Ababa;
    Jaigaon;IN;;Asia/Kolkata;
    Atibaia;BR;;America/Sao_Paulo;
    Batāla;IN;;Asia/Kolkata;
    Grenoble;FR;;Europe/Paris;
    Sāmarrā’;IQ;;Asia/Baghdad;
    Tempe Junction;US;Arizona;America/Phoenix;
    Palmdale;US;California;America/Los_Angeles;
    George Town;MY;;Asia/Kuala_Lumpur;
    El Achir;DZ;;Africa/Algiers;
    Hayward;US;California;America/Los_Angeles;
    Orai;IN;;Asia/Kolkata;
    Thốt Nốt;VN;;Asia/Ho_Chi_Minh;
    Gweru;ZW;;Africa/Harare;
    Abaetetuba;BR;;America/Belem;
    Centro Habana;CU;;America/Havana;
    Panguíla;AO;;Africa/Luanda;
    Bukit Batok New Town;SG;;Asia/Singapore;
    Chom Thong;TH;;Asia/Bangkok;
    Gol’yanovo;RU;;Europe/Moscow;
    Sunggal;ID;;Asia/Jakarta;
    Admiralteisky;RU;;Europe/Moscow;
    Salzburg;AT;;Europe/Vienna;
    Diourbel;SN;;Africa/Dakar;
    Ueda;JP;;Asia/Tokyo;
    Aberdeen;HK;;Asia/Hong_Kong;
    Salinas;US;California;America/Los_Angeles;
    San Blas-Canillejas;ES;;Europe/Madrid;
    Cuautla;MX;;America/Mexico_City;
    Perbaungan;ID;;Asia/Jakarta;
    Nong Chok;TH;;Asia/Bangkok;
    Ussuriysk;RU;;Asia/Vladivostok;
    Arif Wala;PK;;Asia/Karachi;
    Nanpiao;CN;;Asia/Shanghai;
    Livorno;IT;;Europe/Rome;
    Río Cuarto;AR;;America/Argentina/Cordoba;
    Harar;ET;;Africa/Addis_Ababa;
    Tiraspol;MD;;Europe/Chisinau;
    Enfield Town;GB;;Europe/London;
    Westonaria;ZA;;Africa/Johannesburg;
    Lizhi;CN;;Asia/Shanghai;
    Hitachi-Naka;JP;;Asia/Tokyo;
    Saharsa;IN;;Asia/Kolkata;
    Qalyub;EG;;Africa/Cairo;
    Escuintla;GT;;America/Guatemala;
    Marbella;ES;;Europe/Madrid;
    Ereğli;TR;;Europe/Istanbul;
    Batu Pahat;MY;;Asia/Kuala_Lumpur;
    Sitiawan;MY;;Asia/Kuala_Lumpur;
    Mariveles;PH;;Asia/Manila;
    San Pablo de las Salinas;MX;;America/Mexico_City;
    Lampang;TH;;Asia/Bangkok;
    York;GB;;Europe/London;
    Bạc Liêu;VN;;Asia/Ho_Chi_Minh;
    Juja;KE;;Africa/Nairobi;
    Fès al Bali;MA;;Africa/Casablanca;
    Nek’emtē;ET;;Africa/Addis_Ababa;
    Örebro;SE;;Europe/Stockholm;oerebro
    Katsuta;JP;;Asia/Tokyo;
    Al Miqdādīyah;IQ;;Asia/Baghdad;
    Malabo;GQ;;Africa/Malabo;
    Vidisha;IN;;Asia/Kolkata;
    Tuy Hòa;VN;;Asia/Ho_Chi_Minh;
    Yizhou;CN;;Asia/Shanghai;
    Xinqiao;CN;;Asia/Shanghai;
    Sunnyvale;US;California;America/Los_Angeles;
    Tema;GH;;Africa/Accra;
    Yichun;CN;;Asia/Shanghai;
    Đức Phổ;VN;;Asia/Ho_Chi_Minh;gjuc pho
    San Martin Texmelucan de Labastida;MX;;America/Mexico_City;
    Ar Ramthā;JO;;Asia/Amman;
    Hanumāngarh;IN;;Asia/Kolkata;
    São Mateus;BR;;America/Sao_Paulo;
    Zemun;RS;;Europe/Belgrade;
    Telford;GB;;Europe/London;
    Kisi;NG;;Africa/Lagos;
    Nilópolis;BR;;America/Sao_Paulo;
    Villa Canales;GT;;America/Guatemala;
    Guyong;PH;;Asia/Manila;
    Settat;MA;;Africa/Casablanca;
    Brusque;BR;;America/Sao_Paulo;
    Paço do Lumiar;BR;;America/Fortaleza;
    Jampur;PK;;Asia/Karachi;
    Port Louis;MU;;Indian/Mauritius;bort lois,po-loui,por loui,por-loui,port lois,port louis town,port lui,port luis,port luisas,port luiz,port-louis,port-lui,port-luiso,portlui,portus ludovici,puerto louis,bwr lwys,lu yi gang,phxrt hluys,port luyis,poteulu-iseu,potoruisu
    Kawanishi;JP;;Asia/Tokyo;
    Thānesar;IN;;Asia/Kolkata;
    Kajansi;UG;;Africa/Kampala;
    Al Ḩawāmidīyah;EG;;Africa/Cairo;
    Hassan;IN;;Asia/Kolkata;
    Lianghu;CN;;Asia/Shanghai;
    Tetuán de las Victorias;ES;;Europe/Madrid;
    Kishangarh;IN;;Asia/Kolkata;
    Birendranagar;NP;;Asia/Kathmandu;
    Dalūpura;IN;;Asia/Kolkata;
    Guangshui;CN;;Asia/Shanghai;
    Saint-Denis;RE;;Indian/Reunion;run,saint-denis de la reunion,sen-deni,saengdeuni,snt dnys
    Brăila;RO;;Europe/Bucharest;
    Lyubertsy;RU;;Europe/Moscow;
    Bumba;CD;;Africa/Kinshasa;
    Rudrapur;IN;;Asia/Kolkata;
    La Serena;CL;;America/Santiago;
    Miskolc;HU;;Europe/Budapest;
    Abū Kabīr;EG;;Africa/Cairo;
    Fu’an;CN;;Asia/Shanghai;
    Kitengela;KE;;Africa/Nairobi;
    Frisco;US;Texas;America/Chicago;
    Zhaodong;CN;;Asia/Shanghai;
    Wujiaqu;CN;;Asia/Urumqi;
    Shomolu;NG;;Africa/Lagos;
    Janzūr;LY;;Africa/Tripoli;
    Xai-Xai;MZ;;Africa/Maputo;
    Springfield;US;Massachusetts;America/New_York;
    Nalgonda;IN;;Asia/Kolkata;
    Katabi;UG;;Africa/Kampala;
    Gwangyang;KR;;Asia/Seoul;
    Kovrov;RU;;Europe/Moscow;
    Viranşehir;TR;;Europe/Istanbul;
    Noda;JP;;Asia/Tokyo;
    San Cristóbal;DO;;America/Santo_Domingo;
    East Chattanooga;US;Tennessee;America/New_York;
    Limassol;CY;;Asia/Nicosia;
    Kariya;JP;;Asia/Tokyo;
    Pasadena;US;Texas;America/Chicago;
    Mīt Ghamr;EG;;Africa/Cairo;
    Sanshui;CN;;Asia/Shanghai;
    Jackson;US;Mississippi;America/Chicago;
    Parelheiros;BR;;America/Sao_Paulo;
    Enschede;NL;;Europe/Amsterdam;
    Boshan;CN;;Asia/Shanghai;
    Hazāribāgh;IN;;Asia/Kolkata;
    Yangchun;CN;;Asia/Shanghai;
    Souk Ahras;DZ;;Africa/Algiers;
    Musanze;RW;;Africa/Kigali;
    Medinīpur;IN;;Asia/Kolkata;
    Andong;KR;;Asia/Seoul;
    Bālurghāt;IN;;Asia/Kolkata;
    Pomona;US;California;America/Los_Angeles;
    Valle de La Pascua;VE;;America/Caracas;
    Kreuzberg;DE;;Europe/Berlin;
    Chincha Alta;PE;;America/Lima;
    Cairns;AU;Queensland;Australia/Brisbane;
    Fyzābād;IN;;Asia/Kolkata;
    Thị Trấn Thuận Châu;VN;;Asia/Ho_Chi_Minh;
    Dinapore;IN;;Asia/Kolkata;
    Dingzhou;CN;;Asia/Shanghai;
    Kansas City;US;Kansas;America/Chicago;
    As Samawah;IQ;;Asia/Baghdad;
    Porbandar;IN;;Asia/Kolkata;
    Sinp’o;KP;;Asia/Pyongyang;
    Pengpu;CN;;Asia/Shanghai;
    Wazirabad;PK;;Asia/Karachi;
    Washington Heights;US;New York;America/New_York;
    Lakewood;US;Colorado;America/Denver;
    Baqubah;IQ;;Asia/Baghdad;
    Simele;IQ;;Asia/Baghdad;
    Sumayl;IQ;;Asia/Baghdad;
    Neuss;DE;;Europe/Berlin;
    Chenghua;CN;;Asia/Shanghai;
    Songnim-ni;KP;;Asia/Pyongyang;
    Bānda;IN;;Asia/Kolkata;
    Cần Giuộc;VN;;Asia/Ho_Chi_Minh;
    Balvanera;AR;;America/Argentina/Buenos_Aires;
    Longfeng;CN;;Asia/Shanghai;
    Beining;CN;;Asia/Shanghai;
    Strogino;RU;;Europe/Moscow;
    Gonbad-e Kāvūs;IR;;Asia/Tehran;
    Etwatwa;ZA;;Africa/Johannesburg;
    Higashimurayama;JP;;Asia/Tokyo;
    Garanhuns;BR;;America/Recife;
    Hindupur;IN;;Asia/Kolkata;
    Amsterdam Nieuw-West;NL;;Europe/Amsterdam;
    Stavanger;NO;;Europe/Oslo;
    Bintulu;MY;;Asia/Kuching;
    Poole;GB;;Europe/London;
    Akhmīm;EG;;Africa/Cairo;
    Kohat;PK;;Asia/Karachi;
    Regensburg;DE;;Europe/Berlin;
    Layyah;PK;;Asia/Karachi;
    Girga;EG;;Africa/Cairo;
    Koforidua;GH;;Africa/Accra;
    Bukit Merah Estate;SG;;Asia/Singapore;
    Logroño;ES;;Europe/Madrid;
    Beāwar;IN;;Asia/Kolkata;
    Sykhiv;UA;;Europe/Kyiv;
    Shujaabad;PK;;Asia/Karachi;
    Escondido;US;California;America/Los_Angeles;
    Ṣuwayliḥ;JO;;Asia/Amman;
    Erzincan;TR;;Europe/Istanbul;
    Kırşehir;TR;;Europe/Istanbul;kirsehir
    Zarichnyi;UA;;Europe/Kyiv;
    La Laguna;ES;;Atlantic/Canary;
    Kokshetau;KZ;;Asia/Almaty;
    Eminabad;PK;;Asia/Karachi;
    Anantnag;IN;;Asia/Kolkata;
    Kukichūō;JP;;Asia/Tokyo;
    Badajoz;ES;;Europe/Madrid;
    Serilingampalle;IN;;Asia/Kolkata;
    Malatia-Sebastia;AM;;Asia/Yerevan;
    Talcahuano;CL;;America/Santiago;
    Chillán;CL;;America/Santiago;
    Jaranwala;PK;;Asia/Karachi;
    Kỳ Anh;VN;;Asia/Bangkok;
    Nong Khaem;TH;;Asia/Bangkok;
    Piedras Negras;MX;;America/Matamoros;
    Kızıltepe;TR;;Europe/Istanbul;kiziltepe
    Astoria;US;New York;America/New_York;
    Musashino;JP;;Asia/Tokyo;
    Paranaguá;BR;;America/Sao_Paulo;
    Balashikha;RU;;Europe/Moscow;
    Raigarh;IN;;Asia/Kolkata;
    Gloucester;CA;Ontario;America/Toronto;
    Vryheid;ZA;;Africa/Johannesburg;
    Tordher;PK;;Asia/Karachi;
    Setia Alam;MY;;Asia/Kuala_Lumpur;
    Bandar Tasik Puteri;MY;;Asia/Kuala_Lumpur;
    Dili;TL;;Asia/Dili;dil,delhi,dilhi,dilis,dilium,dilli,dilly,dilo,dily,dyli,nova dili,ntili,di li,diri,dly,dyly,tili
    Gimcheon;KR;;Asia/Seoul;
    Zhulebino;RU;;Europe/Moscow;
    Malkajgiri;IN;;Asia/Kolkata;
    Bercham;MY;;Asia/Kuala_Lumpur;
    Shāntipur;IN;;Asia/Kolkata;
    Chishtian;PK;;Asia/Karachi;
    Playa del Carmen;MX;;America/Cancun;
    Santa Rita;BR;;America/Fortaleza;
    Split;HR;;Europe/Zagreb;
    Ursynów;PL;;Europe/Warsaw;
    Hollywood;US;Florida;America/New_York;
    Madrid Centro;ES;;Europe/Madrid;
    Iguatemi;BR;;America/Sao_Paulo;
    Harunabad;PK;;Asia/Karachi;
    Shūnan;JP;;Asia/Tokyo;
    Agadez;NE;;Africa/Niamey;
    Burnley;GB;;Europe/London;
    Watampone;ID;;Asia/Makassar;
    Sabha;LY;;Africa/Tripoli;
    Disūq;EG;;Africa/Cairo;
    Cagliari;IT;;Europe/Rome;
    Borough Park;US;New York;America/New_York;
    Harrow;GB;;Europe/London;
    Berrechid;MA;;Africa/Casablanca;
    Queimados;BR;;America/Sao_Paulo;
    Tambacounda;SN;;Africa/Dakar;
    Huddersfield;GB;;Europe/London;
    Ārabī;ET;;Africa/Addis_Ababa;
    Kerch;UA;;Europe/Simferopol;
    Saguenay;CA;Quebec;America/Toronto;
    Prenzlauer Berg;DE;;Europe/Berlin;prenzlauer berg bezirk
    Fazenda Rio Grande;BR;;America/Sao_Paulo;
    Komaki;JP;;Asia/Tokyo;
    Marvdasht;IR;;Asia/Tehran;
    Melitopol;UA;;Europe/Kyiv;
    Dunhua;CN;;Asia/Shanghai;
    Bhuj;IN;;Asia/Kolkata;
    Arganzuela;ES;;Europe/Madrid;
    Jyväskylä;FI;;Europe/Helsinki;jyvaeskylae
    Yonago;JP;;Asia/Tokyo;
    Ruqi;SO;;Africa/Mogadishu;
    Rimini;IT;;Europe/Rome;
    Coquitlam;CA;British Columbia;America/Vancouver;
    Aḍ-Ḍawāḥy;EG;;Africa/Cairo;
    Arar;SA;;Asia/Riyadh;
    Valencia;US;California;America/Los_Angeles;
    Moreno;AR;;America/Argentina/Buenos_Aires;
    Tama;JP;;Asia/Tokyo;
    Rockford;US;Illinois;America/Chicago;
    Kalaban-Koro;ML;;Africa/Bamako;
    El Limón;VE;;America/Caracas;
    Nîmes;FR;;Europe/Paris;
    Dundee;GB;;Europe/London;
    Bārākpur;IN;;Asia/Kolkata;
    Sao Rafael;BR;;America/Sao_Paulo;
    Sujiatun;CN;;Asia/Shanghai;
    Astanajapura;ID;;Asia/Jakarta;
    Ciudad Delicias;MX;;America/Chihuahua;
    Siguiri;GN;;Africa/Conakry;
    Mbanza Kongo;AO;;Africa/Luanda;
    Kamsar;GN;;Africa/Conakry;
    East Hampton;US;Virginia;America/New_York;
    Honggang;CN;;Asia/Shanghai;
    Sarrià-Sant Gervasi;ES;;Europe/Madrid;
    Kiambu;KE;;Africa/Nairobi;
    Clermont-Ferrand;FR;;Europe/Paris;
    Joliet;US;Illinois;America/Chicago;
    Barrie;CA;Ontario;America/Toronto;
    Bang Kapi;TH;;Asia/Bangkok;
    Yima;CN;;Asia/Shanghai;
    Savannah;US;Georgia;America/New_York;
    Paterson;US;New Jersey;America/New_York;
    Salamanca;ES;;Europe/Madrid;
    Kolomna;RU;;Europe/Moscow;
    Hājīpur;IN;;Asia/Kolkata;
    Rafsanjān;IR;;Asia/Tehran;
    Hòa Thành;VN;;Asia/Ho_Chi_Minh;
    Mestre;IT;;Europe/Rome;
    As Sālimīyah;KW;;Asia/Kuwait;
    Bridgeport;US;Connecticut;America/New_York;
    Shevchenko;UA;;Europe/Kyiv;
    Kuntsevo;RU;;Europe/Moscow;
    Kragujevac;RS;;Europe/Belgrade;
    Aktau;KZ;;Asia/Aqtau;
    Nusantara;ID;;Asia/Makassar;
    Balcón de la Lisa;CU;;America/Havana;
    Sasarām;IN;;Asia/Kolkata;
    Bohuniya;UA;;Europe/Kyiv;
    Iruma;JP;;Asia/Tokyo;
    Renca;CL;;America/Santiago;
    Naperville;US;Illinois;America/Chicago;
    Manama;BH;;Asia/Bahrain;al manama,al manamah,al-manama,al-manamah,maenamae,manaama,manam,manamae,manamah,manameh,manamo,menama,mename,wgf,aalmanamat,almnamh,almnamt,mai na ma,mai na mai,mnamh
    Colima;MX;;America/Mexico_City;
    Bhimavaram;IN;;Asia/Kolkata;
    Lárisa;GR;;Europe/Athens;
    Nakhodka;RU;;Asia/Vladivostok;
    Debre Birhan;ET;;Africa/Addis_Ababa;
    Cacuaco;AO;;Africa/Luanda;
    Aix-en-Provence;FR;;Europe/Paris;
    Cam Ranh;VN;;Asia/Ho_Chi_Minh;
    Jalalpur Jattan;PK;;Asia/Karachi;
    Matanzas;CU;;America/Havana;
    Beed;IN;;Asia/Kolkata;
    Khasnahzān;IQ;;Asia/Baghdad;
    Taozhou;CN;;Asia/Shanghai;
    Saint-Quentin-en-Yvelines;FR;;Europe/Paris;
    Bandar Bukit Raja;MY;;Asia/Kuala_Lumpur;
    Blackburn;GB;;Europe/London;
    Rosemont–La Petite-Patrie;CA;Quebec;America/Toronto;rosemont-la petite-patrie
    Colina;CL;;America/Santiago;
    Burāri;IN;;Asia/Kolkata;
    Ruda Śląska;PL;;Europe/Warsaw;
    Nouadhibou;MR;;Africa/Nouakchott;
    Puerto Plata;DO;;America/Santo_Domingo;
    Urdaneta;PH;;Asia/Manila;
    Chamberí;ES;;Europe/Madrid;
    Krishnanagar;IN;;Asia/Kolkata;
    Xinji;CN;;Asia/Shanghai;
    Jutiapa;GT;;America/Guatemala;
    Chitradurga;IN;;Asia/Kolkata;
    Bueng Kum;TH;;Asia/Bangkok;
    Cambridge;GB;;Europe/London;
    Kampung Pasir Gudang Baru;MY;;Asia/Kuala_Lumpur;
    Kampung Sungai Glugur;MY;;Asia/Kuala_Lumpur;
    Dibrugarh;IN;;Asia/Kolkata;
    Médéa;DZ;;Africa/Algiers;
    Taishan;CN;;Asia/Shanghai;
    El Eulma;DZ;;Africa/Algiers;
    Pécs;HU;;Europe/Budapest;
    Giá Rai;VN;;Asia/Ho_Chi_Minh;
    Abohar;IN;;Asia/Kolkata;
    Tiruvannamalai;IN;;Asia/Kolkata;
    Teixeira de Freitas;BR;;America/Bahia;
    Gainesville;US;Florida;America/New_York;
    Concordia;AR;;America/Argentina/Cordoba;
    Botucatu;BR;;America/Sao_Paulo;
    Fujieda;JP;;Asia/Tokyo;
    Spanish Town;JM;;America/Jamaica;
    Blackpool;GB;;Europe/London;
    Urganch;UZ;;Asia/Samarkand;
    Bukoba;TZ;;Africa/Dar_es_Salaam;
    Kaithal;IN;;Asia/Kolkata;
    Ingombota;AO;;Africa/Luanda;
    Brest;FR;;Europe/Paris;
    Basildon;GB;;Europe/London;
    Franco da Rocha;BR;;America/Sao_Paulo;
    Salamanca;ES;;Europe/Madrid;
    Villeray–Saint-Michel–Parc-Extension;CA;Quebec;America/Toronto;villeray-saint-michel-parc-extension
    Mesquite;US;Texas;America/Chicago;
    Ashikaga;JP;;Asia/Tokyo;
    Huyện Lâm Hà;VN;;Asia/Ho_Chi_Minh;
    Acheng;CN;;Asia/Shanghai;
    Kelowna;CA;British Columbia;America/Vancouver;
    Umarkot;PK;;Asia/Karachi;
    León;NI;;America/Managua;
    Kakamigahara;JP;;Asia/Tokyo;
    Le Mans;FR;;Europe/Paris;
    Lodhran;PK;;Asia/Karachi;
    Campo Largo;BR;;America/Sao_Paulo;
    Trois-Rivières;CA;Quebec;America/Toronto;
    Hailin;CN;;Asia/Shanghai;
    Amsterdam-Zuid;NL;;Europe/Amsterdam;
    Tsuchiura;JP;;Asia/Tokyo;
    Elektrostal’;RU;;Europe/Moscow;
    Balasore;IN;;Asia/Kolkata;
    Yong’an;CN;;Asia/Shanghai;
    Paris 11e Arrondissement;FR;;Europe/Paris;
    Kampong Pasir Ris;SG;;Asia/Singapore;
    Huelva;ES;;Europe/Madrid;
    Navoiy;UZ;;Asia/Samarkand;
    Syracuse;US;New York;America/New_York;
    Pinetown;ZA;;Africa/Johannesburg;
    Teshi Old Town;GH;;Africa/Accra;
    Biryulëvo;RU;;Europe/Moscow;
    Orekhovo-Borisovo;RU;;Europe/Moscow;
    Kusatsu;JP;;Asia/Tokyo;
    Amsterdam-West;NL;;Europe/Amsterdam;
    Nanjin;CN;;Asia/Shanghai;
    Guelph;CA;Ontario;America/Toronto;
    Qianjiang;CN;;Asia/Shanghai;
    Ramna Maidan;BD;;Asia/Dhaka;
    Godhra;IN;;Asia/Kolkata;
    Khemisset;MA;;Africa/Casablanca;
    Çanakkale;TR;;Europe/Istanbul;
    Torrance;US;California;America/Los_Angeles;
    Três Lagoas;BR;;America/Campo_Grande;
    San Jose;PH;;Asia/Manila;
    Ladysmith;ZA;;Africa/Johannesburg;
    Lévis;CA;Quebec;America/Toronto;
    Cachoeirinha;BR;;America/Sao_Paulo;
    Heidelberg;DE;;Europe/Berlin;
    Fresnillo;MX;;America/Mexico_City;
    Touggourt;DZ;;Africa/Algiers;
    Shillong;IN;;Asia/Kolkata;
    Surprise;US;Arizona;America/Phoenix;
    Norwich;GB;;Europe/London;
    Tịnh Biên;VN;;Asia/Ho_Chi_Minh;
    Moriguchi;JP;;Asia/Tokyo;
    Amiens;FR;;Europe/Paris;
    Cai Lậy;VN;;Asia/Ho_Chi_Minh;
    Rewāri;IN;;Asia/Kolkata;
    Basirhat City;IN;;Asia/Kolkata;
    Novyye Kuz’minki;RU;;Europe/Moscow;
    Kuz’minki;RU;;Europe/Moscow;
    Aalborg;DK;;Europe/Copenhagen;
    La Trinidad;PH;;Asia/Manila;
    Ghardaïa;DZ;;Africa/Algiers;
    Timika;ID;;Asia/Jayapura;
    Pyatigorsk;RU;;Europe/Moscow;
    Teófilo Otoni;BR;;America/Sao_Paulo;
    Mbanza-Ngungu;CD;;Africa/Kinshasa;
    Mercier–Hochelaga-Maisonneuve;CA;Quebec;America/Toronto;mercier-hochelaga-maisonneuve
    Okinawa;JP;;Asia/Tokyo;
    Middlesbrough;GB;;Europe/London;
    Shahrisabz;UZ;;Asia/Samarkand;
    Moro;PK;;Asia/Karachi;
    Ch’ŏngdan-ŭp;KP;;Asia/Pyongyang;
    Sant Andreu;ES;;Europe/Madrid;
    Rybnik;PL;;Europe/Warsaw;
    Saïda;DZ;;Africa/Algiers;
    Metairie Terrace;US;Louisiana;America/Chicago;
    Tuzla;BA;;Europe/Sarajevo;
    Kovpakivskyi;UA;;Europe/Kyiv;
    eMbalenhle;ZA;;Africa/Johannesburg;
    Trindade;BR;;America/Sao_Paulo;
    Khanpur;PK;;Asia/Karachi;
    Columbia;US;South Carolina;America/New_York;
    Inezgane;MA;;Africa/Casablanca;
    Puerto Cortez;HN;;America/Tegucigalpa;
    Pasadena;US;California;America/Los_Angeles;
    Kāsipur;BD;;Asia/Dhaka;
    Toowoomba;AU;Queensland;Australia/Brisbane;
    Paderborn;DE;;Europe/Berlin;
    Misato, Saitama;JP;;Asia/Tokyo;
    Chhatarpur;IN;;Asia/Kolkata;
    Kimberley;ZA;;Africa/Johannesburg;
    Alto Hospicio;CL;;America/Santiago;
    Ciego de Ávila;CU;;America/Havana;
    Samālūţ;EG;;Africa/Cairo;
    Chertanovo Yuzhnoye;RU;;Europe/Moscow;
    Jieshou;CN;;Asia/Shanghai;
    Maykop;RU;;Europe/Moscow;
    Attock City;PK;;Asia/Karachi;
    Kisaran;ID;;Asia/Jakarta;
    Mojokerto;ID;;Asia/Jakarta;
    Facatativá;CO;;America/Bogota;
    Masai;MY;;Asia/Kuala_Lumpur;
    Punto Fijo;VE;;America/Caracas;
    Myingyan;MM;;Asia/Yangon;
    Kamālshahr;IR;;Asia/Tehran;
    Mandsaur;IN;;Asia/Kolkata;
    Zheleznodorozhnyy;RU;;Europe/Moscow;
    Chas;IN;;Asia/Kolkata;
    Jahrom;IR;;Asia/Tehran;
    Tours;FR;;Europe/Paris;
    Pālanpur;IN;;Asia/Kolkata;
    Bondoukou;CI;;Africa/Abidjan;
    Chichicastenango;GT;;America/Guatemala;
    Tarragona;ES;;Europe/Madrid;
    Cachoeirinha;BR;;America/Sao_Paulo;
    Tobruk;LY;;Africa/Tripoli;
    Sinch’ŏn-ŭp;KP;;Asia/Pyongyang;
    Abbotsford;CA;British Columbia;America/Vancouver;
    Circoiscrizione II;IT;;Europe/Rome;
    Bolton;GB;;Europe/London;
    Yushu;CN;;Asia/Shanghai;
    Piteşti;RO;;Europe/Bucharest;
    Fukayachō;JP;;Asia/Tokyo;
    Potosí;BO;;America/La_Paz;
    Usera;ES;;Europe/Madrid;
    Limoges;FR;;Europe/Paris;
    Cangaiba;BR;;America/Sao_Paulo;
    Salto;BR;;America/Sao_Paulo;
    Asaka;JP;;Asia/Tokyo;
    Ghazni;AF;;Asia/Kabul;
    Orange;US;California;America/Los_Angeles;
    Wola;PL;;Europe/Warsaw;
    Sanhe;CN;;Asia/Shanghai;
    Īlām;IR;;Asia/Tehran;
    Shimotoda;JP;;Asia/Tokyo;
    Comodoro Rivadavia;AR;;America/Argentina/Catamarca;
    Kampung Sungai Ara;MY;;Asia/Kuala_Lumpur;
    Fullerton;US;California;America/Los_Angeles;
    Killeen;US;Texas;America/Chicago;
    Norilsk;RU;;Asia/Krasnoyarsk;
    Lleida;ES;;Europe/Madrid;
    Coimbra;PT;;Europe/Lisbon;
    Mtwara;TZ;;Africa/Dar_es_Salaam;
    Manjhand;PK;;Asia/Karachi;
    Beni;CD;;Africa/Lubumbashi;
    Debre Mark’os;ET;;Africa/Addis_Ababa;
    Norzagaray;PH;;Asia/Manila;
    Qeładizê;IQ;;Asia/Baghdad;qeladize
    Vila Curuca;BR;;America/Sao_Paulo;
    Nigel;ZA;;Africa/Johannesburg;
    Shengavit;AM;;Asia/Yerevan;
    Catacamas;HN;;America/Tegucigalpa;
    Buea;CM;;Africa/Douala;
    Shuizhai;CN;;Asia/Shanghai;
    Al’met’yevsk;RU;;Europe/Moscow;
    Motherwell;ZA;;Africa/Johannesburg;
    Paris 12e Arrondissement;FR;;Europe/Paris;
    McAllen;US;Texas;America/Chicago;
    Lakhīmpur;IN;;Asia/Kolkata;
    Ishinomaki;JP;;Asia/Tokyo;
    Mpumalanga;ZA;;Africa/Johannesburg;
    Mian Channun;PK;;Asia/Karachi;
    Ji Paraná;BR;;America/Porto_Velho;
    Zaanstad;NL;;Europe/Amsterdam;
    Kabin Buri;TH;;Asia/Bangkok;
    Kuwana;JP;;Asia/Tokyo;
    Ayacucho;PE;;America/Lima;
    Torbat-e Ḩeydarīyeh;IR;;Asia/Tehran;
    Shanhaiguan;CN;;Asia/Shanghai;
    Şaḩam;OM;;Asia/Muscat;
    Chamartín;ES;;Europe/Madrid;
    Abéché;TD;;Africa/Ndjamena;
    Peristéri;GR;;Europe/Athens;
    Amersfoort;NL;;Europe/Amsterdam;
    Darwin;AU;Northern Territory;Australia/Darwin;
    Jeongeup;KR;;Asia/Seoul;
    Bellevue;US;Washington;America/Los_Angeles;
    Korolev;RU;;Europe/Moscow;
    Valsād;IN;;Asia/Kolkata;
    Shinyanga;TZ;;Africa/Dar_es_Salaam;
    Sollentuna;SE;;Europe/Stockholm;
    Yaizu;JP;;Asia/Tokyo;
    Al Hindīyah;IQ;;Asia/Baghdad;
    Payakumbuh;ID;;Asia/Jakarta;
    Damoh;IN;;Asia/Kolkata;
    Āsela;ET;;Africa/Addis_Ababa;
    Haldwani;IN;;Asia/Kolkata;
    Irewe;NG;;Africa/Lagos;
    Batang;ID;;Asia/Jakarta;
    Gbongan;NG;;Africa/Lagos;
    Gama;BR;;America/Sao_Paulo;
    Siem Reap;KH;;Asia/Phnom_Penh;
    Anaco;VE;;America/Caracas;
    Purwodadi;ID;;Asia/Jakarta;
    Koga;JP;;Asia/Tokyo;
    Yuepu;CN;;Asia/Shanghai;
    Hābra;IN;;Asia/Kolkata;
    Sidoarjo;ID;;Asia/Jakarta;
    Kyivskyi;UA;;Europe/Kyiv;
    Şabāḩ as Sālim;KW;;Asia/Kuwait;
    Balneário Camboriú;BR;;America/Sao_Paulo;
    Plaza de la Revolución;CU;;America/Havana;
    Lausanne;CH;;Europe/Zurich;
    Choloma;HN;;America/Tegucigalpa;
    Barcarena;BR;;America/Belem;
    Kairouan;TN;;Africa/Tunis;
    Stockport;GB;;Europe/London;
    Budapest XI. kerület;HU;;Europe/Budapest;
    Huadian;CN;;Asia/Shanghai;
    Crato;BR;;America/Fortaleza;
    Kousséri;CM;;Africa/Douala;
    Weru;ID;;Asia/Jakarta;
    Al-'Ubūr;EG;;Africa/Cairo;
    Kolpino;RU;;Europe/Moscow;
    Itapipoca;BR;;America/Fortaleza;
    Conselheiro Lafaiete;BR;;America/Sao_Paulo;
    Belgrano;AR;;America/Argentina/Buenos_Aires;
    Sarh;TD;;Africa/Ndjamena;
    Gingoog;PH;;Asia/Manila;
    San Juan del Río;MX;;America/Mexico_City;
    Sekondi-Takoradi;GH;;Africa/Accra;
    Liuzhi;CN;;Asia/Shanghai;
    Altamira;BR;;America/Santarem;
    Naga;PH;;Asia/Manila;
    Fuyu;CN;;Asia/Shanghai;
    Wūdān;CN;;Asia/Shanghai;
    Vespasiano;BR;;America/Sao_Paulo;
    Whitby;CA;Ontario;America/Toronto;
    Metairie;US;Louisiana;America/Chicago;
    Chaohu;CN;;Asia/Shanghai;
    Kolār;IN;;Asia/Kolkata;
    Bizerte;TN;;Africa/Tunis;
    Táriba;VE;;America/Caracas;
    Ejigbo;NG;;Africa/Lagos;
    Santa Cruz do Sul;BR;;America/Sao_Paulo;
    Ksar El Kebir;MA;;Africa/Casablanca;
    Paris 11 Popincourt;FR;;Europe/Paris;
    Dabou;CI;;Africa/Abidjan;
    Bukit Panjang New Town;SG;;Asia/Singapore;
    Sao Lucas;BR;;America/Sao_Paulo;
    Paris 12 Reuilly;FR;;Europe/Paris;
    Bertoua;CM;;Africa/Douala;
    Jacmel;HT;;America/Port-au-Prince;
    Srikakulam;IN;;Asia/Kolkata;
    Candelaria;PH;;Asia/Manila;
    Araruama;BR;;America/Sao_Paulo;
    Vĩnh Long;VN;;Asia/Ho_Chi_Minh;
    Praia;CV;;Atlantic/Cape_Verde;braia,cidade da praia,municipio da praia,nossa senhora da graca,pragia,praja,praje,prajo,praya,rai,braya,pei ya,peulaia,pirxa,prayya,puraia
    Resende;BR;;America/Sao_Paulo;
    Liangping;CN;;Asia/Shanghai;
    Kirdāsah;EG;;Africa/Cairo;
    Ponce;PR;;America/Puerto_Rico;
    Doilungdêqên;CN;;Asia/Shanghai;
    Jieshi;CN;;Asia/Shanghai;
    Hejiang;CN;;Asia/Shanghai;
    Pasir Puteh;MY;;Asia/Kuala_Lumpur;
    Mandya;IN;;Asia/Kolkata;
    Xiayang;CN;;Asia/Shanghai;
    Nor Nork;AM;;Asia/Yerevan;
    Bhisho;ZA;;Africa/Johannesburg;
    Freguesia do Ó;BR;;America/Sao_Paulo;
    Subang;ID;;Asia/Jakarta;
    Madhurampur Dehri;IN;;Asia/Kolkata;
    Negombo;LK;;Asia/Colombo;
    Irákleion;GR;;Europe/Athens;
    Hampton;US;Virginia;America/New_York;
    Wuyishan;CN;;Asia/Shanghai;
    Miramar;US;Florida;America/New_York;
    Jiashan;CN;;Asia/Shanghai;
    Jiagedaqi;CN;;Asia/Shanghai;
    Bilqās;EG;;Africa/Cairo;
    Rangkasbitung;ID;;Asia/Jakarta;
    Odintsovo;RU;;Europe/Moscow;
    Foggia;IT;;Europe/Rome;
    Antsiranana;MG;;Indian/Antananarivo;
    Kānchrāpāra;IN;;Asia/Kolkata;
    San Juan Sacatepéquez;GT;;America/Guatemala;
    Minoh;JP;;Asia/Tokyo;
    Funtua;NG;;Africa/Lagos;
    St. Catharines;CA;Ontario;America/Toronto;
    Dawei;MM;;Asia/Yangon;
    Igboho;NG;;Africa/Lagos;
    Gunungsitoli;ID;;Asia/Jakarta;
    Apeldoorn;NL;;Europe/Amsterdam;
    Cidade Lider;BR;;America/Sao_Paulo;
    Marīvān;IR;;Asia/Tehran;
    Phủ Lý;VN;;Asia/Bangkok;
    Divo;CI;;Africa/Abidjan;
    Huinong;CN;;Asia/Shanghai;
    Ebina;JP;;Asia/Tokyo;
    Larache;MA;;Africa/Casablanca;
    Varginha;BR;;America/Sao_Paulo;
    Paris 14 Observatoire;FR;;Europe/Paris;
    Van Nuys;US;California;America/Los_Angeles;
    Būsh;EG;;Africa/Cairo;
    Mlolongo;KE;;Africa/Nairobi;
    Guarapari;BR;;America/Sao_Paulo;
    Tương Mai;VN;;Asia/Bangkok;
    San José del Cabo;MX;;America/Mazatlan;
    West Valley City;US;Utah;America/Denver;
    Kisarazu;JP;;Asia/Tokyo;
    Gejiu;CN;;Asia/Shanghai;
    Bacău;RO;;Europe/Bucharest;
    Saaba;BF;;Africa/Ouagadougou;
    Mingaladon;MM;;Asia/Yangon;
    Dimāpur;IN;;Asia/Kolkata;
    Sasolburg;ZA;;Africa/Johannesburg;
    Cheras;MY;;Asia/Kuala_Lumpur;
    Tasek Glugor;MY;;Asia/Kuala_Lumpur;
    Osorno;CL;;America/Santiago;
    Amsterdam-Oost;NL;;Europe/Amsterdam;
    Araras;BR;;America/Sao_Paulo;
    Tumxuk;CN;;Asia/Shanghai;
    Kushtia;BD;;Asia/Dhaka;
    Pitalito;CO;;America/Bogota;
    Baliuag;PH;;Asia/Manila;
    Hoàn Kiếm;VN;;Asia/Bangkok;
    Isahaya;JP;;Asia/Tokyo;
    San Juan;PH;;Asia/Manila;
    Dayton;US;Ohio;America/New_York;
    Cẩm Phả Mines;VN;;Asia/Ho_Chi_Minh;
    Petapa;GT;;America/Guatemala;
    Māler Kotla;IN;;Asia/Kolkata;
    Buguma;NG;;Africa/Lagos;
    Itaituba;BR;;America/Santarem;
    Ahuntsic-Cartierville;CA;Quebec;America/Toronto;
    Pyay;MM;;Asia/Yangon;
    Shiqiao;CN;;Asia/Shanghai;
    Rabak;SD;;Africa/Khartoum;
    Tây Ninh;VN;;Asia/Ho_Chi_Minh;
    Le Vieux-Longueuil;CA;Quebec;America/Toronto;
    Tyre;LB;;Asia/Beirut;
    Kutaisi;GE;;Asia/Tbilisi;
    Andīmeshk;IR;;Asia/Tehran;
    Siwān;IN;;Asia/Kolkata;
    Madrid;CO;;America/Bogota;
    Angono;PH;;Asia/Manila;
    Cartago;CO;;America/Bogota;
    Shahreẕā;IR;;Asia/Tehran;
    Hinthada;MM;;Asia/Yangon;
    Apucarana;BR;;America/Sao_Paulo;
    Cap-Haïtien;HT;;America/Port-au-Prince;
    Baturaja;ID;;Asia/Jakarta;
    Inazawa;JP;;Asia/Tokyo;
    Rodriguez;PH;;Asia/Manila;
    Kalol;IN;;Asia/Kolkata;
    Mīāndoāb;IR;;Asia/Tehran;
    São Mateus;BR;;America/Sao_Paulo;
    Laghouat;DZ;;Africa/Algiers;
    Nevinnomyssk;RU;;Europe/Moscow;
    San Mateo;PH;;Asia/Manila;
    Ţahţā;EG;;Africa/Cairo;
    San Juan;PH;;Asia/Manila;
    Sibiu;RO;;Europe/Bucharest;
    Olathe;US;Kansas;America/Chicago;
    El Geneina Fort;SD;;Africa/Khartoum;
    Ikirun;NG;;Africa/Lagos;
    Shenglilu;CN;;Asia/Shanghai;
    San Nicolás de los Arroyos;AR;;America/Argentina/Buenos_Aires;
    Léogâne;HT;;America/Port-au-Prince;
    Vila Jacui;BR;;America/Sao_Paulo;
    Adiwerna;ID;;Asia/Jakarta;
    Cametá;BR;;America/Belem;
    Al Qurnah;IQ;;Asia/Baghdad;
    Abakaliki;NG;;Africa/Lagos;
    Vitória de Santo Antão;BR;;America/Recife;
    Marianao;CU;;America/Havana;
    Warren;US;Michigan;America/Detroit;
    Cizre;TR;;Europe/Istanbul;
    Circoiscrizione VIII;IT;;Europe/Rome;
    Bānkura;IN;;Asia/Kolkata;
    İnegol;TR;;Europe/Istanbul;
    Ebetsu;JP;;Asia/Tokyo;
    Anyama;CI;;Africa/Abidjan;
    Jiawang;CN;;Asia/Shanghai;
    Singaraja;ID;;Asia/Makassar;
    Pātan;IN;;Asia/Kolkata;
    Würzburg;DE;;Europe/Berlin;wuerzburg
    Barysaw;BY;;Europe/Minsk;
    Đồng Hới;VN;;Asia/Bangkok;gjong hoi
    Randfontein;ZA;;Africa/Johannesburg;
    Pervouralsk;RU;;Asia/Yekaterinburg;
    Gondā City;IN;;Asia/Kolkata;
    Madīnat Ḩamad;BH;;Asia/Bahrain;
    Ōme;JP;;Asia/Tokyo;
    Sinnūris;EG;;Africa/Cairo;
    Votorantim;BR;;America/Sao_Paulo;
    Milagro;EC;;America/Guayaquil;
    Jaú;BR;;America/Sao_Paulo;
    Thandwe;MM;;Asia/Yangon;
    Thornton;US;Colorado;America/Denver;
    Valdivia;CL;;America/Santiago;
    Olmaliq;UZ;;Asia/Tashkent;
    Okrika;NG;;Africa/Lagos;
    High Wycombe;GB;;Europe/London;
    Carrollton;US;Texas;America/Chicago;
    Talisay;PH;;Asia/Manila;
    Gao;ML;;Africa/Bamako;
    Dhaulpur;IN;;Asia/Kolkata;
    Tarime;TZ;;Africa/Dar_es_Salaam;
    Kentron;AM;;Asia/Yerevan;
    Milton;CA;Ontario;America/Toronto;
    M'Sila;DZ;;Africa/Algiers;
    Narita;JP;;Asia/Tokyo;
    Franceville;GA;;Africa/Libreville;
    Puqi;CN;;Asia/Shanghai;
    Tondabayashichō;JP;;Asia/Tokyo;
    Sandachō;JP;;Asia/Tokyo;
    Gondiā;IN;;Asia/Kolkata;
    Dunedin;NZ;;Pacific/Auckland;
    Kislovodsk;RU;;Europe/Moscow;
    Kyauktan;MM;;Asia/Yangon;
    Schaerbeek;BE;;Europe/Brussels;
    Hoofddorp;NL;;Europe/Amsterdam;
    Machiques;VE;;America/Caracas;
    Palakkad;IN;;Asia/Kolkata;
    Silifke;TR;;Europe/Istanbul;
    Charleston;US;South Carolina;America/New_York;
    Langley;CA;British Columbia;America/Vancouver;
    Midland;US;Texas;America/Chicago;
    Fujinomiya;JP;;Asia/Tokyo;
    Mingala Tangnyunt;MM;;Asia/Yangon;
    Innsbruck;AT;;Europe/Vienna;
    Bragança;BR;;America/Belem;
    Kingston;CA;Ontario;America/Toronto;
    Wugang;CN;;Asia/Shanghai;
    Gloucester;GB;;Europe/London;
    Kabal;PK;;Asia/Karachi;
    Waco;US;Texas;America/Chicago;
    Cerro;CU;;America/Havana;
    Zama;JP;;Asia/Tokyo;
    Manokwari;ID;;Asia/Jayapura;
    Valinhos;BR;;America/Sao_Paulo;
    Dimitrovgrad;RU;;Europe/Ulyanovsk;
    Zhalantun;CN;;Asia/Shanghai;
    Bettiah;IN;;Asia/Kolkata;
    Maijdi;BD;;Asia/Dhaka;
    São Félix do Xingu;BR;;America/Belem;
    San Pedro Garza García;MX;;America/Monterrey;
    Sapucaia do Sul;BR;;America/Sao_Paulo;
    Kombolcha;ET;;Africa/Addis_Ababa;
    Muricay;PH;;Asia/Manila;
    Sterling Heights;US;Michigan;America/Detroit;
    Surat Thani;TH;;Asia/Bangkok;
    Fürth;DE;;Europe/Berlin;fuerth
    Ferrara;IT;;Europe/Rome;
    Quận Đức Thịnh;VN;;Asia/Ho_Chi_Minh;quan gjuc thinh
    Isidro Casanova;AR;;America/Argentina/Buenos_Aires;
    Ōmuta;JP;;Asia/Tokyo;
    Villa Mercedes;CL;;America/Santiago;
    Fuji;CN;;Asia/Shanghai;
    Palwal;IN;;Asia/Kolkata;
    Bielany;PL;;Europe/Warsaw;
    Dawukou;CN;;Asia/Shanghai;
    Bulaon;PH;;Asia/Manila;
    Garut;ID;;Asia/Jakarta;
    Ajdabiya;LY;;Africa/Tripoli;
    Abiko;JP;;Asia/Tokyo;
    Kadoma;JP;;Asia/Tokyo;
    Majie;CN;;Asia/Shanghai;
    Bhakkar;PK;;Asia/Karachi;
    Rio Pequeno;BR;;America/Sao_Paulo;
    Kāshmar;IR;;Asia/Tehran;
    Jijel;DZ;;Africa/Algiers;
    Martapura;ID;;Asia/Makassar;
    Villeurbanne;FR;;Europe/Paris;
    Hải Châu;VN;;Asia/Ho_Chi_Minh;
    Limbe;CM;;Africa/Douala;
    Rānīganj;IN;;Asia/Kolkata;
    Hepo;CN;;Asia/Shanghai;
    Iranshahr;IR;;Asia/Tehran;
    Soubré;CI;;Africa/Abidjan;
    Onomichi;JP;;Asia/Tokyo;
    Denton;US;Texas;America/Chicago;
    Etah;IN;;Asia/Kolkata;
    Pīlibhīt;IN;;Asia/Kolkata;
    Shangzhi;CN;;Asia/Shanghai;
    Lashio;MM;;Asia/Yangon;
    Kharkiv Tractor Plant Microdistrict;UA;;Europe/Kyiv;
    Novomoskovsk;RU;;Europe/Moscow;
    Matsubara;JP;;Asia/Tokyo;
    Abengourou;CI;;Africa/Abidjan;
    Al Bāb;SY;;Asia/Damascus;
    Shuangcheng;CN;;Asia/Shanghai;
    Circoiscrizione III;IT;;Europe/Rome;
    Exeter;GB;;Europe/London;
    Ho;GH;;Africa/Accra;
    Narowal;PK;;Asia/Karachi;
    Lào Cai;VN;;Asia/Bangkok;
    Al Ajaylat;LY;;Africa/Tripoli;
    Udon Thani;TH;;Asia/Bangkok;
    Baḥarkah;IQ;;Asia/Baghdad;
    Bayan Lepas;MY;;Asia/Kuala_Lumpur;
    Petrogradka;RU;;Europe/Moscow;
    Rajapalayam;IN;;Asia/Kolkata;
    Zipaquirá;CO;;America/Bogota;
    Jīroft;IR;;Asia/Tehran;
    Cedar Rapids;US;Iowa;America/Chicago;
    Dongyang;CN;;Asia/Shanghai;
    Nantou;CN;;Asia/Shanghai;
    Botad;IN;;Asia/Kolkata;
    Nablus;PS;;Asia/Hebron;
    New Haven;US;Connecticut;America/New_York;
    Arcahaie;HT;;America/Port-au-Prince;
    Jiazi;CN;;Asia/Shanghai;
    Foumban;CM;;Africa/Douala;
    Roseville;US;California;America/Los_Angeles;
    Quilpué;CL;;America/Santiago;
    Rawson;AR;;America/Argentina/San_Juan;
    Sīdī Ḥusayn;TN;;Africa/Tunis;
    Kati;ML;;Africa/Bamako;
    Seri Kembangan;MY;;Asia/Kuala_Lumpur;
    Kembangan;SG;;Asia/Singapore;
    Colchester;GB;;Europe/London;
    Umeå;SE;;Europe/Stockholm;
    Din Daeng;TH;;Asia/Bangkok;
    Chaman;PK;;Asia/Karachi;
    Sennar;SD;;Africa/Khartoum;
    Masaya;NI;;America/Managua;
    Visalia;US;California;America/Los_Angeles;
    Nankana Sahib;PK;;Asia/Karachi;
    Sonārgaon;BD;;Asia/Dhaka;
    San Martin;PE;;America/Lima;
    Dongxing;CN;;Asia/Shanghai;
    Tottenham;GB;;Europe/London;
    Aley;LB;;Asia/Beirut;
    Zugló;HU;;Europe/Budapest;
    Tychy;PL;;Europe/Warsaw;
    Caála;AO;;Africa/Luanda;
    Ramenki;RU;;Europe/Moscow;
    Cambridge;CA;Ontario;America/Toronto;
    Mardin;TR;;Europe/Istanbul;
    Pingxiang;CN;;Asia/Shanghai;
    Zwolle;NL;;Europe/Amsterdam;
    Baidoa;SO;;Africa/Mogadishu;
    Sầm Sơn;VN;;Asia/Ho_Chi_Minh;
    Santo António;CN;;Asia/Macau;
    Lugazi;UG;;Africa/Kampala;
    Salford;GB;;Europe/London;
    Mandi Bahauddin;PK;;Asia/Karachi;
    Tokat;TR;;Europe/Istanbul;
    Erebuni;AM;;Asia/Yerevan;
    Ô Môn;VN;;Asia/Ho_Chi_Minh;
    Gapan;PH;;Asia/Manila;
    Deoria;IN;;Asia/Kolkata;
    Bayambang;PH;;Asia/Manila;
    Mianwali;PK;;Asia/Karachi;
    Bat Yam;IL;;Asia/Jerusalem;
    Coral Springs;US;Florida;America/New_York;
    Sherbrooke;CA;Quebec;America/Toronto;
    Al Bayḑā’;LY;;Africa/Tripoli;
    Jardim Helena;BR;;America/Sao_Paulo;
    Sabará;BR;;America/Sao_Paulo;
    Acilia-Castel Fusano-Ostia Antica;IT;;Europe/Rome;
    Charlottenburg;DE;;Europe/Berlin;
    Thousand Oaks;US;California;America/Los_Angeles;
    Columbia;US;Missouri;America/Chicago;
    Győr;HU;;Europe/Budapest;
    Colatina;BR;;America/Sao_Paulo;
    Copiapó;CL;;America/Santiago;
    Kokubunji;JP;;Asia/Tokyo;
    Quibdó;CO;;America/Bogota;
    Guelmim;MA;;Africa/Casablanca;
    Charallave;VE;;America/Caracas;
    Shahr-e Kord;IR;;Asia/Tehran;
    Malambo;CO;;America/Bogota;
    Tatuí;BR;;America/Sao_Paulo;
    Iwakuni;JP;;Asia/Tokyo;
    Leiyang;CN;;Asia/Shanghai;
    Białołeka;PL;;Europe/Warsaw;bialoleka
    Cadiz;PH;;Asia/Manila;
    Carnot;CF;;Africa/Bangui;
    Zacatecas;MX;;America/Mexico_City;
    Elizabeth;US;New Jersey;America/New_York;
    Zyablikovo;RU;;Europe/Moscow;
    Daur;PK;;Asia/Karachi;
    Bingöl;TR;;Europe/Istanbul;bingoel
    Copacabana;BR;;America/Sao_Paulo;
    Sātkhira;BD;;Asia/Dhaka;
    Parung;ID;;Asia/Jakarta;
    Palo Negro;VE;;America/Caracas;
    Stamford;US;Connecticut;America/New_York;
    Idlib;SY;;Asia/Damascus;
    Moanda;CD;;Africa/Kinshasa;
    Sīnah;IQ;;Asia/Baghdad;
    Ōsaki;JP;;Asia/Tokyo;
    Magelang;ID;;Asia/Jakarta;
    Concord;US;California;America/Los_Angeles;
    Leiria;PT;;Europe/Lisbon;
    Puno;PE;;America/Lima;
    Kamyshin;RU;;Europe/Volgograd;
    Shuanglonghu;CN;;Asia/Shanghai;
    Nimach;IN;;Asia/Kolkata;
    Kafr ad Dawwār;EG;;Africa/Cairo;
    Águas Claras;BR;;America/Sao_Paulo;
    Bosque Saúde;BR;;America/Sao_Paulo;
    Novocheboksarsk;RU;;Europe/Moscow;
    Besançon;FR;;Europe/Paris;
    Thành phố Sông Công;VN;;Asia/Ho_Chi_Minh;
    Rosario;PH;;Asia/Manila;
    Khardah;IN;;Asia/Kolkata;
    Sakakah;SA;;Asia/Riyadh;
    Khenifra;MA;;Africa/Casablanca;
    Al Manāqil;SD;;Africa/Khartoum;
    Rustavi;GE;;Asia/Tbilisi;
    Jose Bonifacio;BR;;America/Sao_Paulo;
    Manzanillo;CU;;America/Havana;
    Yavatmāl;IN;;Asia/Kolkata;
    Hālīsahar;IN;;Asia/Kolkata;
    Serpukhov;RU;;Europe/Moscow;
    Rionegro;CO;;America/Bogota;
    Shache;CN;;Asia/Shanghai;
    Siheungdong;KR;;Asia/Seoul;
    Khanna;IN;;Asia/Kolkata;
    Koidu;SL;;Africa/Freetown;
    Norman;US;Oklahoma;America/Chicago;
    Mosquera;CO;;America/Bogota;
    Orekhovo-Borisovo Severnoye;RU;;Europe/Moscow;
    Ivanovskoye;RU;;Europe/Moscow;
    Bento Gonçalves;BR;;America/Sao_Paulo;
    Buôn Hồ;VN;;Asia/Ho_Chi_Minh;
    Chũ;VN;;Asia/Bangkok;
    Västerås;SE;;Europe/Stockholm;vaesteras
    Seto;JP;;Asia/Tokyo;
    Alhambra;US;Arizona;America/Phoenix;
    Titāgarh;IN;;Asia/Kolkata;
    Newcastle under Lyme;GB;;Europe/London;
    Opole;PL;;Europe/Warsaw;
    Worcester;ZA;;Africa/Johannesburg;
    Elbląg;PL;;Europe/Warsaw;
    Gaojing;CN;;Asia/Shanghai;
    Sirajganj;BD;;Asia/Dhaka;
    Jequié;BR;;America/Bahia;
    Płock;PL;;Europe/Warsaw;plock
    Siguatepeque;HN;;America/Tegucigalpa;
    Wałbrzych;PL;;Europe/Warsaw;walbrzych
    Mykilska Borshchahivka;UA;;Europe/Kyiv;
    Yevlakh;AZ;;Asia/Baku;
    Al Manzalah;EG;;Africa/Cairo;
    Wau;SS;;Africa/Juba;
    Songnan;CN;;Asia/Shanghai;
    Södermalm;SE;;Europe/Stockholm;soedermalm
    Athens;US;Georgia;America/New_York;
    Amaigbo;NG;;Africa/Lagos;
    Vila Mariana;BR;;America/Sao_Paulo;
    Chiang Mai;TH;;Asia/Bangkok;
    Lafia;NG;;Africa/Lagos;
    Jiangyou;CN;;Asia/Shanghai;
    Cikampek;ID;;Asia/Jakarta;
    Mustafābād;IN;;Asia/Kolkata;
    Tengyue;CN;;Asia/Shanghai;
    Shajing;CN;;Asia/Shanghai;
    Jinfeng;CN;;Asia/Shanghai;
    Sancti Spíritus;CU;;America/Havana;
    Mataró;ES;;Europe/Madrid;
    Barretos;BR;;America/Sao_Paulo;
    Kent;US;Washington;America/Los_Angeles;
    Pakokku;MM;;Asia/Yangon;
    Murom;RU;;Europe/Moscow;
    Daska;PK;;Asia/Karachi;
    Sertãozinho;BR;;America/Sao_Paulo;
    Hāthras;IN;;Asia/Kolkata;
    Pulong Santa Cruz;PH;;Asia/Manila;
    Klaten;ID;;Asia/Jakarta;
    Khasavyurt;RU;;Europe/Moscow;
    Neftekamsk;RU;;Asia/Yekaterinburg;
    Villaverde;ES;;Europe/Madrid;
    Simi Valley;US;California;America/Los_Angeles;
    Bayawan;PH;;Asia/Manila;
    Shakargarh;PK;;Asia/Karachi;
    Jorhat;IN;;Asia/Kolkata;
    Santa Cruz;PH;;Asia/Manila;
    La Victoria;VE;;America/Caracas;
    Pakpattan;PK;;Asia/Karachi;
    Jingzhi;CN;;Asia/Shanghai;
    Danshui;CN;;Asia/Shanghai;
    Circoiscrizione V;IT;;Europe/Rome;
    Solihull;GB;;Europe/London;
    East Los Angeles;US;California;America/Los_Angeles;
    Lalitpur;IN;;Asia/Kolkata;
    Jombang;ID;;Asia/Jakarta;
    Maxixe;MZ;;Africa/Maputo;
    Nakhon Ratchasima;TH;;Asia/Bangkok;
    Chinandega;NI;;America/Managua;
    Al Jadīd;LY;;Africa/Tripoli;
    Lambaré;PY;;America/Asuncion;
    Iizuka;JP;;Asia/Tokyo;
    Hua Hin;TH;;Asia/Bangkok;
    San Carlos del Zulia;VE;;America/Caracas;
    Vilkhivskyi;UA;;Europe/Kyiv;
    Rafaḩ;PS;;Asia/Gaza;
    Ampang;MY;;Asia/Kuala_Lumpur;
    Guntakal;IN;;Asia/Kolkata;
    Ālā'ĕr;CN;;Asia/Urumqi;
    Santa Clara;US;California;America/Los_Angeles;
    Pithampur;IN;;Asia/Kolkata;
    Paseh;ID;;Asia/Jakarta;
    Mothīhāri;IN;;Asia/Kolkata;
    Koganei;JP;;Asia/Tokyo;
    Retiro;ES;;Europe/Madrid;
    Nossa Senhora de Fátima;CN;;Asia/Macau;
    Sunset Park;US;New York;America/New_York;
    Topeka;US;Kansas;America/Chicago;
    Orléans;CA;Ontario;America/Toronto;
    Paek'ak;KP;;Asia/Pyongyang;
    Huicheng;CN;;Asia/Shanghai;
    Puerto Ayacucho;VE;;America/Caracas;
    Gashua;NG;;Africa/Lagos;
    Les Cayes;HT;;America/Port-au-Prince;
    Salerno;IT;;Europe/Rome;
    Savannakhet;LA;;Asia/Vientiane;
    Watford;GB;;Europe/London;
    Munūf;EG;;Africa/Cairo;
    Guará;BR;;America/Sao_Paulo;
    Giresun;TR;;Europe/Istanbul;
    Xiazhen;CN;;Asia/Shanghai;
    Chaeryŏng-ni;KP;;Asia/Pyongyang;
    Kastamonu;TR;;Europe/Istanbul;
    Kanhangad;IN;;Asia/Kolkata;
    ‘Ajlūn;JO;;Asia/Amman;
    Derince;TR;;Europe/Istanbul;
    Sukawati;ID;;Asia/Makassar;
    Jagdalpur;IN;;Asia/Kolkata;
    Kuopio;FI;;Europe/Helsinki;
    Bang Sue;TH;;Asia/Bangkok;
    Mailsi;PK;;Asia/Karachi;
    Los Ángeles;CL;;America/Santiago;
    Haimen;CN;;Asia/Shanghai;
    Karabük;TR;;Europe/Istanbul;karabuek
    Ntuzuma;ZA;;Africa/Johannesburg;
    Tsuruoka;JP;;Asia/Tokyo;
    Saint Peters;GB;;Europe/London;
    Barbacena;BR;;America/Sao_Paulo;
    Uruma;JP;;Asia/Tokyo;
    Debre Tabor;ET;;Africa/Addis_Ababa;
    Sakiet ed Daier;TN;;Africa/Tunis;
    Nzega;TZ;;Africa/Dar_es_Salaam;
    Abilene;US;Texas;America/Chicago;
    Ban Samae Dam;TH;;Asia/Bangkok;
    Shahecheng;CN;;Asia/Shanghai;
    Kumbo;CM;;Africa/Douala;
    Ottawa South;CA;Ontario;America/Toronto;
    Az Zulfī;SA;;Asia/Riyadh;
    Dokri;PK;;Asia/Karachi;
    Willemstad;CW;;America/Curacao;vilemstad,vilemstadas,vilemstade,vilemstado,villemstad,villemstant,willemsted,billemseutateu,uiremusutatto,vilemastada,villemstatu,wei lian si ta de,willems tad,wylmstad
    Tyoply Stan;RU;;Europe/Moscow;
    Bălţi;MD;;Europe/Chisinau;
    Sultan Kudarat;PH;;Asia/Manila;
    Jagādhri;IN;;Asia/Kolkata;
    Huixquilucan;MX;;America/Mexico_City;
    Arapongas;BR;;America/Sao_Paulo;
    Semnan;IR;;Asia/Tehran;
    León;ES;;Europe/Madrid;
    San Francisco de Macorís;DO;;America/Santo_Domingo;
    Yushu;CN;;Asia/Shanghai;
    Yuanlin;TW;;Asia/Taipei;
    Santa Tecla;SV;;America/El_Salvador;
    Sorriso;BR;;America/Cuiaba;
    Ciudad Valles;MX;;America/Mexico_City;
    Ouahigouya;BF;;Africa/Ouagadougou;
    Poblacion;PH;;Asia/Manila;
    Kashihara-shi;JP;;Asia/Tokyo;
    Ağrı;TR;;Europe/Istanbul;agri
    Ashmūn;EG;;Africa/Cairo;
    Leeuwarden;NL;;Europe/Amsterdam;
    Bến Tre;VN;;Asia/Ho_Chi_Minh;
    Monza;IT;;Europe/Rome;
    New Mirpur City;PK;;Asia/Karachi;
    Chía;CO;;America/Bogota;
    Olanchito;HN;;America/Tegucigalpa;
    Koreatown;US;California;America/Los_Angeles;
    Targówek;PL;;Europe/Warsaw;
    Lecheng;CN;;Asia/Shanghai;
    Nancun;CN;;Asia/Shanghai;
    Marand;IR;;Asia/Tehran;
    As Sinbillāwayn;EG;;Africa/Cairo;
    Crawley;GB;;Europe/London;
    Rudnyy;KZ;;Asia/Qostanay;
    Magangué;CO;;America/Bogota;
    Itaguaí;BR;;America/Sao_Paulo;
    Bemowo;PL;;Europe/Warsaw;
    Metz;FR;;Europe/Paris;
    Jiupu;CN;;Asia/Shanghai;
    Dārjiling;IN;;Asia/Kolkata;
    Baoshan;CN;;Asia/Shanghai;
    Salvaleón de Higüey;DO;;America/Santo_Domingo;salvaleon de higueey
    Butanta;BR;;America/Sao_Paulo;
    Thaton;MM;;Asia/Yangon;
    Budapest III. kerület;HU;;Europe/Budapest;
    Kurichchi;IN;;Asia/Kolkata;
    Lumajang;ID;;Asia/Jakarta;
    Ise;JP;;Asia/Tokyo;
    Hagonoy;PH;;Asia/Manila;
    Samandağ;TR;;Europe/Istanbul;
    Caraguatatuba;BR;;America/Sao_Paulo;
    Birigui;BR;;America/Sao_Paulo;
    Pinsk;BY;;Europe/Minsk;
    Telde;ES;;Atlantic/Canary;
    Indramayu;ID;;Asia/Jakarta;
    Relizane;DZ;;Africa/Algiers;
    Bordj el Kiffan;DZ;;Africa/Algiers;
    Manas;KG;;Asia/Bishkek;
    Kirishima;JP;;Asia/Tokyo;
    Orizaba;MX;;America/Mexico_City;
    Luoyang;CN;;Asia/Shanghai;
    Toba Tek Singh;PK;;Asia/Karachi;
    Honmachi;JP;;Asia/Tokyo;
    Wolfsburg;DE;;Europe/Berlin;
    Niihama;JP;;Asia/Tokyo;
    Umuarama;BR;;America/Sao_Paulo;
    Jiaohe;CN;;Asia/Shanghai;
    Igarassu;BR;;America/Recife;
    Tsaritsyno;RU;;Europe/Moscow;
    Dos Hermanas;ES;;Europe/Madrid;
    Ajapnyak;AM;;Asia/Yerevan;
    Tabuk;PH;;Asia/Manila;
    Dam Dam;IN;;Asia/Kolkata;
    Hoima;UG;;Africa/Kampala;
    Wuda;CN;;Asia/Shanghai;
    Az Zubayr;IQ;;Asia/Baghdad;
    Schöneberg;DE;;Europe/Berlin;schoeneberg
    Beppu;JP;;Asia/Tokyo;
    Hardoī;IN;;Asia/Kolkata;
    Behbahān;IR;;Asia/Tehran;
    Itatiba;BR;;America/Sao_Paulo;
    Huangzhou;CN;;Asia/Shanghai;
    Sheepshead Bay;US;New York;America/New_York;
    Puruliya;IN;;Asia/Kolkata;
    Ubon Ratchathani;TH;;Asia/Bangkok;
    Virginia;ZA;;Africa/Johannesburg;
    Brits;ZA;;Africa/Johannesburg;
    Recklinghausen;DE;;Europe/Berlin;
    Zhoucun;CN;;Asia/Shanghai;
    Cherkessk;RU;;Europe/Moscow;
    Haveli Lakha;PK;;Asia/Karachi;
    Al Maḩmūdīyah;IQ;;Asia/Baghdad;
    Maastricht;NL;;Europe/Amsterdam;
    Amherst;US;New York;America/New_York;
    Tekirdağ;TR;;Europe/Istanbul;
    Shahr-e Ṣadrā;IR;;Asia/Tehran;
    Victorville;US;California;America/Los_Angeles;
    Burton upon Trent;GB;;Europe/London;
    Calumpit;PH;;Asia/Manila;
    Lat Phrao;TH;;Asia/Bangkok;
    Göttingen;DE;;Europe/Berlin;goettingen
    Titiwangsa;MY;;Asia/Kuala_Lumpur;
    Phasi Charoen;TH;;Asia/Bangkok;
    Veshnyaki;RU;;Europe/Moscow;
    Presnenskiy;RU;;Europe/Moscow;
    Zābol;IR;;Asia/Tehran;
    Kaya;BF;;Africa/Ouagadougou;
    Xiangcheng;CN;;Asia/Shanghai;
    Dharmavaram;IN;;Asia/Kolkata;
    Gokalpur;IN;;Asia/Kolkata;
    Ādīgrat;ET;;Africa/Addis_Ababa;
    Kotamobagu;ID;;Asia/Makassar;
    Carora;VE;;America/Caracas;
    Vallejo;US;California;America/Los_Angeles;
    Bhadreswar;IN;;Asia/Kolkata;
    Dorūd;IR;;Asia/Tehran;
    Bern;CH;;Europe/Zurich;brn,bann,beirn,ben,bern osh,berna,bernas,berne,berno,bundesstadt,atharvaveda,ban he na,barana,barna,beleun,berni,berun,bo en,bo er ni,byrn,pern
    San Pedro de la Paz;CL;;America/Santiago;
    Nagaon;IN;;Asia/Kolkata;
    Lahti;FI;;Europe/Helsinki;
    Vejalpur;IN;;Asia/Kolkata;
    Longshui;CN;;Asia/Shanghai;
    Siracusa;IT;;Europe/Rome;
    Mubende;UG;;Africa/Kampala;
    Stara Zagora;BG;;Europe/Sofia;
    Ondjiva;AO;;Africa/Luanda;
    Alberton;ZA;;Africa/Johannesburg;
    Gràcia;ES;;Europe/Madrid;
    Chikmagalūr;IN;;Asia/Kolkata;
    Ekibastuz;KZ;;Asia/Almaty;
    Algeciras;ES;;Europe/Madrid;
    Lafayette;US;Louisiana;America/Chicago;
    Lianhe;CN;;Asia/Shanghai;
    Chico;US;California;America/Los_Angeles;
    Bhadrak;IN;;Asia/Kolkata;
    Bagé;BR;;America/Sao_Paulo;
    North Stamford;US;Connecticut;America/New_York;
    Bergamo;IT;;Europe/Rome;
    Ruse;BG;;Europe/Sofia;
    Sawai Madhopur;IN;;Asia/Kolkata;
    Chơn Thành;VN;;Asia/Ho_Chi_Minh;
    Ambikāpur;IN;;Asia/Kolkata;
    Eunápolis;BR;;America/Bahia;
    Apalit;PH;;Asia/Manila;
    Hartford;US;Connecticut;America/New_York;
    Bukittinggi;ID;;Asia/Jakarta;
    Dolisie;CG;;Africa/Brazzaville;
    Zyuzino;RU;;Europe/Moscow;
    Ejido;VE;;America/Caracas;
    Berkeley;US;California;America/Los_Angeles;
    Nova Lima;BR;;America/Sao_Paulo;
    Plaridel;PH;;Asia/Manila;
    West Palm Beach;US;Florida;America/New_York;
    Kashiwara;JP;;Asia/Tokyo;
    Uruguaiana;BR;;America/Sao_Paulo;
    Ikoma;JP;;Asia/Tokyo;
    Heilbronn;DE;;Europe/Berlin;
    El Mourouj;TN;;Africa/Tunis;
    Ţūz Khūrmātū;IQ;;Asia/Baghdad;
    Trento;IT;;Europe/Rome;
    Shahdad Kot;PK;;Asia/Karachi;
    Catchiungo;AO;;Africa/Luanda;
    Ingolstadt;DE;;Europe/Berlin;
    Toa Payoh New Town;SG;;Asia/Singapore;
    Lichuan;CN;;Asia/Shanghai;
    Bukit Bintang;MY;;Asia/Kuala_Lumpur;
    La Concepción;VE;;America/Caracas;
    Ulm;DE;;Europe/Berlin;
    Mandoli;IN;;Asia/Kolkata;
    San Carlos;VE;;America/Caracas;
    Włocławek;PL;;Europe/Warsaw;wloclawek
    Allentown;US;Pennsylvania;America/New_York;
    Satara;IN;;Asia/Kolkata;
    Charsadda;PK;;Asia/Karachi;
    Bao'an Centre;CN;;Asia/Shanghai;
    Fernando de la Mora;PY;;America/Asuncion;
    Chūru;IN;;Asia/Kolkata;
    Perugia;IT;;Europe/Rome;
    Gangāpur;IN;;Asia/Kolkata;
    Zhujing;CN;;Asia/Shanghai;
    Bồ Đề;VN;;Asia/Bangkok;bo gje
    Guelma;DZ;;Africa/Algiers;
    Zhaoyuan;CN;;Asia/Shanghai;
    Nabatîyé et Tahta;LB;;Asia/Beirut;
    Rustaq;OM;;Asia/Muscat;
    Solntsevo;RU;;Europe/Moscow;
    Orekhovo-Zuyevo;RU;;Europe/Moscow;
    Cabudwaaq;SO;;Africa/Addis_Ababa;
    International City;AE;;Asia/Dubai;
    Dubai Marina;AE;;Asia/Dubai;
    Gereida;SD;;Africa/Khartoum;
    Cheremushky;UA;;Europe/Kyiv;
    Madhyapur Thimi;NP;;Asia/Kathmandu;
    Saint-Louis-de-Terrebonne;CA;Quebec;America/Toronto;
    Evansville;US;Indiana;America/Chicago;
    Bonon;CI;;Africa/Abidjan;
    Bottrop;DE;;Europe/Berlin;
    Ghotki;PK;;Asia/Karachi;
    Kwekwe;ZW;;Africa/Harare;
    Malindi;KE;;Africa/Nairobi;
    Ban I Chang;TH;;Asia/Bangkok;
    Rize;TR;;Europe/Istanbul;
    Almirante Tamandaré;BR;;America/Sao_Paulo;
    Palm Bay;US;Florida;America/New_York;
    Ann;MM;;Asia/Yangon;
    Leiden;NL;;Europe/Amsterdam;
    Thon Buri;TH;;Asia/Bangkok;
    Ajax;CA;Ontario;America/Toronto;
    Bergedorf;DE;;Europe/Berlin;
    Sambrial;PK;;Asia/Karachi;
    Pescara;IT;;Europe/Rome;
    Modakeke;NG;;Africa/Lagos;
    Nobeoka;JP;;Asia/Tokyo;
    Silang;PH;;Asia/Manila;
    Amanfrom;GH;;Africa/Accra;
    Marituba;BR;;America/Belem;
    Paulo Afonso;BR;;America/Bahia;
    Moḩammad Shahr;IR;;Asia/Tehran;
    Īẕeh;IR;;Asia/Tehran;
    Nazilli;TR;;Europe/Istanbul;
    Daitō;JP;;Asia/Tokyo;
    Hòa Cường;VN;;Asia/Ho_Chi_Minh;
    Lira;UG;;Africa/Kampala;
    Pforzheim;DE;;Europe/Berlin;
    Salihli;TR;;Europe/Istanbul;
    Arabkir;AM;;Asia/Yerevan;
    Port Dickson;MY;;Asia/Kuala_Lumpur;
    Berkane;MA;;Africa/Casablanca;
    Catanduva;BR;;America/Sao_Paulo;
    Dordrecht;NL;;Europe/Amsterdam;
    Battambang;KH;;Asia/Phnom_Penh;
    Offenbach;DE;;Europe/Berlin;
    Kitami;JP;;Asia/Tokyo;
    Vĩnh Yên;VN;;Asia/Bangkok;
    Madhavaram;IN;;Asia/Kolkata;
    Cagua;VE;;America/Caracas;
    Fujairah;AE;;Asia/Dubai;
    Mandimba;MZ;;Africa/Maputo;
    Reykjavík;IS;;Atlantic/Reykjavik;rek,recwic,refkiavik,rehjkjavik,reiciavicia,reicivic,reikiavik,reikiavike,reikjaveks,reikjavik,reikjavika,reikjavikas,reiquiavik,reiquiavique,rejkijavik,rejkjavik,rejkjaviko,rekyavik,reykiavica,reykjavikur,reykjawik,reykyabik,reykyavik,kartuli,lei ke ya wei ke,leikyabikeu,reikyavuiku,rekavik,rekh ya wik,rekjabhika,rekjavika,rekyavika,reyikyavik,rykjawk,rykyafyk,rykyawk,rykyawyk
    Dohad;IN;;Asia/Kolkata;
    Cheltenham;GB;;Europe/London;
    Huaraz;PE;;America/Lima;
    Santa Coloma de Gramenet;ES;;Europe/Madrid;
    Santana;BR;;America/Belem;
    Araxá;BR;;America/Sao_Paulo;
    Piraquara;BR;;America/Sao_Paulo;
    Barshi;IN;;Asia/Kolkata;
    Bắc Quang;VN;;Asia/Ho_Chi_Minh;
    Xunchang;CN;;Asia/Shanghai;
    Hưng Yên;VN;;Asia/Bangkok;
    Miramar;MX;;America/Monterrey;
    Bremerhaven;DE;;Europe/Berlin;
    Queenstown;ZA;;Africa/Johannesburg;
    Nanbin;CN;;Asia/Shanghai;
    Bandar-e Anzalī;IR;;Asia/Tehran;
    Khlong Luang;TH;;Asia/Bangkok;
    Ādilābād;IN;;Asia/Kolkata;
    Fargo;US;North Dakota;America/Chicago;
    Brugge;BE;;Europe/Brussels;
    Jhunjhunūn;IN;;Asia/Kolkata;
    Iguala de la Independencia;MX;;America/Mexico_City;
    Sarandi;BR;;America/Sao_Paulo;
    Zomba;MW;;Africa/Blantyre;
    Sepatan;ID;;Asia/Jakarta;
    Malita;PH;;Asia/Manila;
    Zielona Góra;PL;;Europe/Warsaw;
    Luodian;CN;;Asia/Shanghai;
    Jetpur;IN;;Asia/Kolkata;
    Tsentralno-Miskyi;UA;;Europe/Kyiv;
    Uppal Kalan;IN;;Asia/Kolkata;
    São Lourenço da Mata;BR;;America/Recife;
    Maghāghah;EG;;Africa/Cairo;
    Pita Kotte;LK;;Asia/Colombo;
    Guiguinto;PH;;Asia/Manila;
    Gudivāda;IN;;Asia/Kolkata;
    Setúbal;PT;;Europe/Lisbon;
    Torrejón de Ardoz;ES;;Europe/Madrid;
    Aizu-Wakamatsu;JP;;Asia/Tokyo;
    Bama;NG;;Africa/Lagos;
    Ilobu;NG;;Africa/Lagos;
    Manolo Fortich;PH;;Asia/Manila;
    Itabira;BR;;America/Sao_Paulo;
    Kiến An;VN;;Asia/Bangkok;
    Jandira;BR;;America/Sao_Paulo;
    Guaratinguetá;BR;;America/Sao_Paulo;
    San Rafael;AR;;America/Argentina/Mendoza;
    Shaoshan;CN;;Asia/Shanghai;
    Troparëvo;RU;;Europe/Moscow;
    Bārān;IN;;Asia/Kolkata;
    Narmadapuram;IN;;Asia/Kolkata;
    Amreli;IN;;Asia/Kolkata;
    Nakhon Pathom;TH;;Asia/Bangkok;
    Kakegawa;JP;;Asia/Tokyo;
    Manfalūţ;EG;;Africa/Cairo;
    Handa;JP;;Asia/Tokyo;
    Wushan;CN;;Asia/Shanghai;
    Friedrichshain;DE;;Europe/Berlin;friedrichshain bezirk
    Abomey;BJ;;Africa/Porto-Novo;
    Sokodé;TG;;Africa/Lome;
    Araguari;BR;;America/Sao_Paulo;
    Tarnów;PL;;Europe/Warsaw;
    Bangkok Noi;TH;;Asia/Bangkok;
    Jalingo;NG;;Africa/Lagos;
    Raposo Tavares;BR;;America/Sao_Paulo;
    Saanich;CA;British Columbia;America/Vancouver;
    Ibanda;UG;;Africa/Kampala;
    Bairro da Penha;BR;;America/Sao_Paulo;
    Nyíregyháza;HU;;Europe/Budapest;
    Sano;JP;;Asia/Tokyo;
    Karatsu;JP;;Asia/Tokyo;
    Achinsk;RU;;Asia/Krasnoyarsk;
    Pudukkottai;IN;;Asia/Kolkata;
    Shunyi;CN;;Asia/Shanghai;
    Rotherham;GB;;Europe/London;
    Ciudad de Villa de Álvarez;MX;;America/Mexico_City;
    Banyuwangi;ID;;Asia/Jakarta;
    Rouiba;DZ;;Africa/Algiers;
    Tebingtinggi;ID;;Asia/Jakarta;
    Tigwav;HT;;America/Port-au-Prince;
    Narasaraopet;IN;;Asia/Kolkata;
    Lisala;CD;;Africa/Kinshasa;
    Badin;PK;;Asia/Karachi;
    Banfora;BF;;Africa/Ouagadougou;
    Punta Arenas;CL;;America/Punta_Arenas;
    Kadoma;ZW;;Africa/Harare;
    Midsayap;PH;;Asia/Manila;
    Camboriú;BR;;America/Sao_Paulo;
    Pyin Oo Lwin;MM;;Asia/Yangon;
    Clearwater;US;Florida;America/New_York;
    Himamaylan;PH;;Asia/Manila;
    Independence;US;Missouri;America/Chicago;
    Heroica Guaymas;MX;;America/Hermosillo;
    Kedungwuni;ID;;Asia/Jakarta;
    Ilebo;CD;;Africa/Lubumbashi;
    Kristiansand;NO;;Europe/Oslo;
    Longjing;CN;;Asia/Shanghai;
    Kroonstad;ZA;;Africa/Johannesburg;
    Remscheid;DE;;Europe/Berlin;
    Billings;US;Montana;America/Denver;
    Möng Yang;MM;;Asia/Yangon;moeng yang
    Čačak;RS;;Europe/Belgrade;
    Ann Arbor;US;Michigan;America/Detroit;
    Los Baños;PH;;Asia/Manila;
    Duekoué;CI;;Africa/Abidjan;
    Higashikurume;JP;;Asia/Tokyo;
    Rishra;IN;;Asia/Kolkata;
    Pinhais;BR;;America/Sao_Paulo;
    Kyzyl;RU;;Asia/Krasnoyarsk;
    Cadiz;ES;;Europe/Madrid;
    Dąbrowa Górnicza;PL;;Europe/Warsaw;
    Passos;BR;;America/Sao_Paulo;
    Tacurong;PH;;Asia/Manila;
    Fāqūs;EG;;Africa/Cairo;
    Hōfu;JP;;Asia/Tokyo;
    Gabela;AO;;Africa/Luanda;
    Serangoon;SG;;Asia/Singapore;
    Serangoon New Town;SG;;Asia/Singapore;
    Funza;CO;;America/Bogota;
    Merauke;ID;;Asia/Jayapura;
    Baripāda;IN;;Asia/Kolkata;
    Kōnosu;JP;;Asia/Tokyo;
    Soreang;ID;;Asia/Jakarta;
    Smolyanskyi;UA;;Europe/Kyiv;
    Noord;NL;;Europe/Amsterdam;
    Dinaig;PH;;Asia/Manila;
    Manp’o;KP;;Asia/Pyongyang;
    Muktsar;IN;;Asia/Kolkata;
    El Monte;US;California;America/Los_Angeles;
    Tubarão;BR;;America/Sao_Paulo;
    Forlì;IT;;Europe/Rome;
    Azamgarh;IN;;Asia/Kolkata;
    Santa Maria;BR;;America/Sao_Paulo;
    Masaka;UG;;Africa/Kampala;
    Cờ Đỏ;VN;;Asia/Ho_Chi_Minh;co gjo
    Taldykorgan;KZ;;Asia/Almaty;
    Moncloa-Aravaca;ES;;Europe/Madrid;
    Gulin;CN;;Asia/Shanghai;
    Al Majaz;AE;;Asia/Dubai;
    Thung Khru;TH;;Asia/Bangkok;
    Barnāla;IN;;Asia/Kolkata;
    Yelahanka;IN;;Asia/Kolkata;
    Pattaya;TH;;Asia/Bangkok;
    Chittorgarh;IN;;Asia/Kolkata;
    Chenggu;CN;;Asia/Shanghai;
    Harlem;US;New York;America/New_York;
    Orléans;FR;;Europe/Paris;
    Rouen;FR;;Europe/Paris;
    Tinsukia;IN;;Asia/Kolkata;
    Westminster;US;Colorado;America/Denver;
    Dasha;CN;;Asia/Shanghai;
    Yakeshi;CN;;Asia/Shanghai;
    Ipiranga;BR;;America/Sao_Paulo;
    Makumbako;TZ;;Africa/Dar_es_Salaam;
    Khargone;IN;;Asia/Kolkata;
    Mariara;VE;;America/Caracas;
    Digos;PH;;Asia/Manila;
    Tshilenge;CD;;Africa/Lubumbashi;
    Aïn Beïda;DZ;;Africa/Algiers;
    Andīsheh;IR;;Asia/Tehran;
    Shahre Jadide Andisheh;IR;;Asia/Tehran;
    Breves;BR;;America/Belem;
    Alcobendas;ES;;Europe/Madrid;
    Kissidougou;GN;;Africa/Conakry;
    San Tung Chung Hang;HK;;Asia/Hong_Kong;
    Taganskiy;RU;;Europe/Moscow;
    Round Rock;US;Texas;America/Chicago;
    Noginsk;RU;;Europe/Moscow;
    Tinaquillo;VE;;America/Caracas;
    Wilmington;US;North Carolina;America/New_York;
    Cavite City;PH;;Asia/Manila;
    Campo Grande;BR;;America/Sao_Paulo;
    East Harlem;US;New York;America/New_York;
    Formosa;BR;;America/Sao_Paulo;
    Tandil;AR;;America/Argentina/Buenos_Aires;
    Zoetermeer;NL;;Europe/Amsterdam;
    São Gonçalo do Amarante;BR;;America/Fortaleza;
    Sri Jayewardenepura Kotte;LK;;Asia/Colombo;
    Nasushiobara;JP;;Asia/Tokyo;
    Várzea Paulista;BR;;America/Sao_Paulo;
    Baisha;CN;;Asia/Shanghai;
    Banī Mazār;EG;;Africa/Cairo;
    Taunsa;PK;;Asia/Karachi;
    Urasoe;JP;;Asia/Tokyo;
    Santana;BR;;America/Sao_Paulo;
    Yelets;RU;;Europe/Moscow;
    Suan Luang;TH;;Asia/Bangkok;
    Parla;ES;;Europe/Madrid;
    Mỹ Hào;VN;;Asia/Bangkok;
    Anliu;CN;;Asia/Shanghai;
    Ribeirão Pires;BR;;America/Sao_Paulo;
    Recanto das Emas;BR;;America/Sao_Paulo;
    Chunga;ZM;;Africa/Lusaka;
    Bīshah;SA;;Asia/Riyadh;
    Novo-Peredelkino;RU;;Europe/Moscow;
    Baidyabāti;IN;;Asia/Kolkata;
    Okigwe;NG;;Africa/Lagos;
    Ar Rifā‘;BH;;Asia/Bahrain;
    Kasese;UG;;Africa/Kampala;
    Tianfu;CN;;Asia/Shanghai;
    Arvada;US;Colorado;America/Denver;
    Otaru;JP;;Asia/Tokyo;
    Tayabas;PH;;Asia/Manila;
    Inkisi;CD;;Africa/Kinshasa;
    Iriga City;PH;;Asia/Manila;
    Thornhill;CA;Ontario;America/Toronto;
    Vacoas;MU;;Indian/Mauritius;
    Beaumont;US;Texas;America/Chicago;
    Vlorë;AL;;Europe/Tirane;
    Sanxia;TW;;Asia/Taipei;
    Provo;US;Utah;America/Denver;
    Tucuruí;BR;;America/Belem;
    Bastī;IN;;Asia/Kolkata;
    Peoria;US;Illinois;America/Chicago;
    Ezeiza;AR;;America/Argentina/Buenos_Aires;
    Lasnamäe;EE;;Europe/Tallinn;lasnamaee
    Xiva;UZ;;Asia/Samarkand;
    Amasya;TR;;Europe/Istanbul;
    Mendoza;AR;;America/Argentina/Mendoza;
    Balkh;AF;;Asia/Kabul;
    Cubatão;BR;;America/Sao_Paulo;
    Mingshui;CN;;Asia/Shanghai;
    Vila Medeiros;BR;;America/Sao_Paulo;
    Phong Điền;VN;;Asia/Bangkok;phong gjien
    Nova Serrana;BR;;America/Sao_Paulo;
    Wang Thonglang;TH;;Asia/Bangkok;
    Carlsbad;US;California;America/Los_Angeles;
    Mandera;KE;;Africa/Nairobi;
    Qiaotou;CN;;Asia/Shanghai;
    Gyumri;AM;;Asia/Yerevan;
    Silopi;TR;;Europe/Istanbul;
    Gangavati;IN;;Asia/Kolkata;
    Ambur;IN;;Asia/Kolkata;
    Tangará da Serra;BR;;America/Cuiaba;
    Gorzów Wielkopolski;PL;;Europe/Warsaw;
    Simões Filho;BR;;America/Bahia;
    Giridih;IN;;Asia/Kolkata;
    Phool Nagar;PK;;Asia/Karachi;
    Quezon;PH;;Asia/Manila;
    Aryanah;TN;;Africa/Tunis;
    Tungipara;BD;;Asia/Dhaka;
    Ichinoseki;JP;;Asia/Tokyo;
    Khenchela;DZ;;Africa/Algiers;
    Khon Kaen;TH;;Asia/Bangkok;
    Odessa;US;Texas;America/Chicago;
    Catalão;BR;;America/Sao_Paulo;
    Tando Muhammad Khan;PK;;Asia/Karachi;
    Springfield;US;Illinois;America/Chicago;
    Somaroboro;ZA;;Africa/Johannesburg;
    Guadalajara de Buga;CO;;America/Bogota;
    Pamanukan;ID;;Asia/Jakarta;
    Codó;BR;;America/Fortaleza;
    Pardīs;IR;;Asia/Tehran;
    Pleiku;VN;;Asia/Ho_Chi_Minh;
    Downey;US;California;America/Los_Angeles;
    Lower Hutt;NZ;;Pacific/Auckland;
    Yuyao;CN;;Asia/Shanghai;
    Hatsukaichi;JP;;Asia/Tokyo;
    Rānyah;IQ;;Asia/Baghdad;
    Tung Chung;HK;;Asia/Hong_Kong;
    Salto;UY;;America/Montevideo;
    Korolyov;UA;;Europe/Kyiv;
    Siirt;TR;;Europe/Istanbul;
    Zhaozhou;CN;;Asia/Shanghai;
    Villa Lugano;AR;;America/Argentina/Buenos_Aires;
    Ochakovo-Matveyevskoye;RU;;Europe/Moscow;
    Punta Cardón;VE;;America/Caracas;
    Akishima;JP;;Asia/Tokyo;
    Itacoatiara;BR;;America/Manaus;
    Chililabombwe;ZM;;Africa/Lusaka;
    Rivière-des-Prairies–Pointe-aux-Trembles;CA;Quebec;America/Toronto;riviere-des-prairies-pointe-aux-trembles
    Worthing;GB;;Europe/London;
    Navojoa;MX;;America/Hermosillo;
    Offa;NG;;Africa/Lagos;
    Tobolsk;RU;;Asia/Yekaterinburg;
    Tōkai;JP;;Asia/Tokyo;
    Wardha;IN;;Asia/Kolkata;
    Wansheng;CN;;Asia/Shanghai;
    Pattoki;PK;;Asia/Karachi;
    Wayaobu;CN;;Asia/Shanghai;
    Hikone;JP;;Asia/Tokyo;
    Nagahama;JP;;Asia/Tokyo;
    Pingshan;CN;;Asia/Shanghai;
    Songyuan;CN;;Asia/Shanghai;
    Maba;CN;;Asia/Shanghai;
    Fujimino;JP;;Asia/Tokyo;
    Doncaster;GB;;Europe/London;
    Bình Thủy;VN;;Asia/Ho_Chi_Minh;
    Dumaguete;PH;;Asia/Manila;
    Budapest XIII. kerület;HU;;Europe/Budapest;
    Nippes;DE;;Europe/Berlin;
    Jaén;ES;;Europe/Madrid;
    Chengqiao;CN;;Asia/Shanghai;
    Chorzów;PL;;Europe/Warsaw;
    Porz am Rhein;DE;;Europe/Berlin;
    Louga;SN;;Africa/Dakar;
    Elmhurst;US;New York;America/New_York;
    Hoàng Mai;VN;;Asia/Bangkok;
    Yaritagua;VE;;America/Caracas;
    Shahdadpur;PK;;Asia/Karachi;
    Itumbiara;BR;;America/Sao_Paulo;
    Khwisero;KE;;Africa/Nairobi;
    Costa Mesa;US;California;America/Los_Angeles;
    Jauharabad;PK;;Asia/Karachi;
    Miami Gardens;US;Florida;America/New_York;
    Bagrām;AF;;Asia/Kabul;
    Chesterfield;GB;;Europe/London;
    North Peoria;US;Illinois;America/Chicago;
    Shchyolkovo;RU;;Europe/Moscow;
    Al Fashn;EG;;Africa/Cairo;
    Fairfield;US;California;America/Los_Angeles;
    Guanabacoa;CU;;America/Havana;
    Hammanskraal;ZA;;Africa/Johannesburg;
    Ōshū;JP;;Asia/Tokyo;
    Taourirt;MA;;Africa/Casablanca;
    Ţalkhā;EG;;Africa/Cairo;
    Neili;TW;;Asia/Taipei;
    Vihari;PK;;Asia/Karachi;
    Youkaichi;JP;;Asia/Tokyo;
    Taonan;CN;;Asia/Shanghai;
    Kazo;JP;;Asia/Tokyo;
    Santa Lucía Cotzumalguapa;GT;;America/Guatemala;
    Jönköping;SE;;Europe/Stockholm;joenkoeping
    City of Port Phillip;AU;Victoria;Australia/Melbourne;
    Tadepalligudem;IN;;Asia/Kolkata;
    Haikou;CN;;Asia/Shanghai;
    Lansing;US;Michigan;America/Detroit;
    Chanduasi;IN;;Asia/Kolkata;
    Bagaha;IN;;Asia/Kolkata;
    Nefteyugansk;RU;;Asia/Yekaterinburg;
    Reutlingen;DE;;Europe/Berlin;
    Bushwick;US;New York;America/New_York;
    Upata;VE;;America/Caracas;
    Shaowu;CN;;Asia/Shanghai;
    Mengmao;CN;;Asia/Shanghai;
    Lawang;ID;;Asia/Jakarta;
    Bouskoura;MA;;Africa/Casablanca;
    Satu Mare;RO;;Europe/Bucharest;
    Itanhaém;BR;;America/Sao_Paulo;
    Kaiyuan;CN;;Asia/Shanghai;
    Kisii;KE;;Africa/Nairobi;
    Petržalka;SK;;Europe/Bratislava;
    Kāzerūn;IR;;Asia/Tehran;
    Ermelino Matarazzo;BR;;America/Sao_Paulo;
    Achalpur;IN;;Asia/Kolkata;
    Planaltina;BR;;America/Sao_Paulo;
    Guanare;VE;;America/Caracas;
    Wuzhishan;CN;;Asia/Shanghai;
    Gravesend;US;New York;America/New_York;
    Rochester;US;Minnesota;America/Chicago;
    Gondal;IN;;Asia/Kolkata;
    Chichawatni;PK;;Asia/Karachi;
    Farīdpur;BD;;Asia/Dhaka;
    Apopa;SV;;America/El_Salvador;
    Carmona;PH;;Asia/Manila;
    Laoag;PH;;Asia/Manila;
    Elgin;US;Illinois;America/Chicago;
    Dharashiv;IN;;Asia/Kolkata;
    Xigang;CN;;Asia/Shanghai;
    Chóngfú;CN;;Asia/Shanghai;
    Taipa;MO;;Asia/Macau;
    Port Blair;IN;;Asia/Kolkata;
    Minatitlán;MX;;America/Mexico_City;
    Esuk Oron;NG;;Africa/Lagos;
    Atbara;SD;;Africa/Khartoum;
    Vicenza;IT;;Europe/Rome;
    Ciudad Guzmán;MX;;America/Mexico_City;
    Ballarat;AU;Victoria;Australia/Melbourne;
    Tocoa;HN;;America/Tegucigalpa;
    West Jordan;US;Utah;America/Denver;
    Bagalkot;IN;;Asia/Kolkata;
    Yeoju;KR;;Asia/Seoul;
    Lomas de Zamora;AR;;America/Argentina/Buenos_Aires;
    Dūmā;SY;;Asia/Damascus;
    Winterthur;CH;;Europe/Zurich;
    Novokuybyshevsk;RU;;Europe/Samara;
    Bou Saâda;DZ;;Africa/Algiers;
    Abnūb;EG;;Africa/Cairo;
    Qūchān;IR;;Asia/Tehran;
    Manacapuru;BR;;America/Manaus;
    Kuningan;ID;;Asia/Jakarta;
    Suriāpet;IN;;Asia/Kolkata;
    Kandy;LK;;Asia/Colombo;
    Zefta;EG;;Africa/Cairo;
    Bangaon;IN;;Asia/Kolkata;
    Inglewood;US;California;America/Los_Angeles;
    Kilis;TR;;Europe/Istanbul;
    Terrebonne;CA;Quebec;America/Toronto;
    Kyimyindine;MM;;Asia/Yangon;
    Set Ka Lay;MM;;Asia/Yangon;
    Chelmsford;GB;;Europe/London;
    Marzahn;DE;;Europe/Berlin;
    Chiquimula;GT;;America/Guatemala;
    Cileunyi;ID;;Asia/Jakarta;
    Ashoknagar Kalyangarh;IN;;Asia/Kolkata;
    Mongu;ZM;;Africa/Lusaka;
    Mulhouse;FR;;Europe/Paris;
    Al Fqih Ben Çalah;MA;;Africa/Casablanca;
    Pulilan;PH;;Asia/Manila;
    Beau Bassin-Rose Hill;MU;;Indian/Mauritius;
    Tuscaloosa;US;Alabama;America/Chicago;
    Sogamoso;CO;;America/Bogota;
    Sainte-Foy–Sillery–Cap-Rouge;CA;Quebec;America/Toronto;sainte-foy-sillery-cap-rouge
    Mbale;UG;;Africa/Kampala;
    Sainte-Foy;CA;Quebec;America/Toronto;
    Montreuil;FR;;Europe/Paris;
    Terni;IT;;Europe/Rome;
    Deesa;IN;;Asia/Kolkata;
    Navadwīp;IN;;Asia/Kolkata;
    Maran;MY;;Asia/Kuala_Lumpur;
    Nandurbar;IN;;Asia/Kolkata;
    Kasuga;JP;;Asia/Tokyo;
    Nsukka;NG;;Africa/Lagos;
    Nguru;NG;;Africa/Lagos;
    Mabopane;ZA;;Africa/Johannesburg;
    Namur;BE;;Europe/Brussels;
    Cambé;BR;;America/Sao_Paulo;
    Encheng;CN;;Asia/Shanghai;
    Herzliya;IL;;Asia/Jerusalem;
    Turhal;TR;;Europe/Istanbul;
    Gò Vấp;VN;;Asia/Ho_Chi_Minh;
    Richardson;US;Texas;America/Chicago;
    Bokhtar;TJ;;Asia/Dushanbe;
    Hadejia;NG;;Africa/Lagos;
    Zhuji;CN;;Asia/Shanghai;
    Perpignan;FR;;Europe/Paris;
    Lowell;US;Massachusetts;America/New_York;
    Lavras;BR;;America/Sao_Paulo;
    São Pedro da Aldeia;BR;;America/Sao_Paulo;
    East Independence;US;Missouri;America/Chicago;
    Caen;FR;;Europe/Paris;
    Açailândia;BR;;America/Fortaleza;
    Kyivskyi;UA;;Europe/Kyiv;
    Borāzjān;IR;;Asia/Tehran;
    Yenangyaung;MM;;Asia/Yangon;
    Gresham;US;Oregon;America/Los_Angeles;
    Antioch;US;California;America/Los_Angeles;
    Paulínia;BR;;America/Sao_Paulo;
    Manzini;SZ;;Africa/Mbabane;
    St. John's;CA;Newfoundland and Labrador;America/St_Johns;
    Delicias;ES;;Europe/Madrid;
    Masindi;UG;;Africa/Kampala;
    Matsutō;JP;;Asia/Tokyo;
    Cambridge;US;Massachusetts;America/New_York;
    Kuchlagh;PK;;Asia/Karachi;
    Sultānpur;IN;;Asia/Kolkata;
    Delhi Cantonment;IN;;Asia/Kolkata;
    Firozpur;IN;;Asia/Kolkata;
    Bayugan;PH;;Asia/Manila;
    High Point;US;North Carolina;America/New_York;
    Datun;CN;;Asia/Shanghai;
    Manchester;US;New Hampshire;America/New_York;
    Bāneh;IR;;Asia/Tehran;
    Gulshan;BD;;Asia/Dhaka;
    Geylang;SG;;Asia/Singapore;
    Kresek;ID;;Asia/Jakarta;
    Bender;MD;;Europe/Chisinau;
    Mbombela;ZA;;Africa/Johannesburg;
    Rodenkirchen;DE;;Europe/Berlin;
    Sembawang Estate;SG;;Asia/Singapore;
    Gabès;TN;;Africa/Tunis;
    Orkney;ZA;;Africa/Johannesburg;
    Qingnian;CN;;Asia/Shanghai;
    Temecula;US;California;America/Los_Angeles;
    Ressano Garcia;MZ;;Africa/Maputo;
    Lucapa;AO;;Africa/Luanda;
    Noyabrsk;RU;;Asia/Yekaterinburg;
    Sengerema;TZ;;Africa/Dar_es_Salaam;
    Mendip;GB;;Europe/London;
    Qal‘at Sukkar;IQ;;Asia/Baghdad;
    An Nu‘mānīyah;IQ;;Asia/Baghdad;
    Kufa;IQ;;Asia/Baghdad;
    Bataysk;RU;;Europe/Moscow;
    Pisa;IT;;Europe/Rome;
    Linshui;CN;;Asia/Shanghai;
    Kamagaya;JP;;Asia/Tokyo;
    Sutton Coldfield;GB;;Europe/London;
    Hailun;CN;;Asia/Shanghai;
    Maramag;PH;;Asia/Manila;
    Kecskemét;HU;;Europe/Budapest;
    Seversk;RU;;Asia/Tomsk;
    Ciamis;ID;;Asia/Jakarta;
    Murrieta;US;California;America/Los_Angeles;
    Brovary;UA;;Europe/Kyiv;
    Santo Antônio de Jesus;BR;;America/Bahia;
    Lak Si;TH;;Asia/Bangkok;
    Wakefield;GB;;Europe/London;
    Centennial;US;Colorado;America/Denver;
    Shilong;CN;;Asia/Shanghai;
    Richmond;US;California;America/Los_Angeles;
    Corona;US;New York;America/New_York;
    Thới Lai;VN;;Asia/Ho_Chi_Minh;
    Vilhena;BR;;America/Porto_Velho;
    Pandit Deen Dayal Upadhyaya Nagar;IN;;Asia/Kolkata;
    Dchira El Jihadia;MA;;Africa/Casablanca;
    Didao;CN;;Asia/Shanghai;
    Arsuz;TR;;Europe/Istanbul;
    Pelabuhanratu;ID;;Asia/Jakarta;
    Marugame;JP;;Asia/Tokyo;
    Arzamas;RU;;Europe/Moscow;
    Habikino;JP;;Asia/Tokyo;
    Phalaborwa;ZA;;Africa/Johannesburg;
    Walthamstow;GB;;Europe/London;
    Pueblo;US;Colorado;America/Denver;
    Guaianases;BR;;America/Sao_Paulo;
    Ijebu-Igbo;NG;;Africa/Lagos;
    Sergiyev Posad;RU;;Europe/Moscow;
    Talisay;PH;;Asia/Manila;
    San Juan;AR;;America/Argentina/San_Juan;
    Sehore;IN;;Asia/Kolkata;
    Jianchang;CN;;Asia/Shanghai;
    Hulan;CN;;Asia/Shanghai;
    Matagalpa;NI;;America/Managua;
    Khlong Toei;TH;;Asia/Bangkok;
    Leninsk-Kuznetsky;RU;;Asia/Novokuznetsk;
    Kamyanets-Podilskyi;UA;;Europe/Kyiv;
    Kiryū;JP;;Asia/Tokyo;
    Handeni;TZ;;Africa/Dar_es_Salaam;
    Balombo;AO;;Africa/Luanda;
    Thunder Bay;CA;Ontario;America/Toronto;
    Iwatsuki;JP;;Asia/Tokyo;
    Pearland;US;Texas;America/Chicago;
    Dehui;CN;;Asia/Shanghai;
    Pangkalanbuun;ID;;Asia/Pontianak;
    Waterbury;US;Connecticut;America/New_York;
    Greeley;US;Colorado;America/Denver;
    Boulogne-Billancourt;FR;;Europe/Paris;
    Warīsān;AE;;Asia/Dubai;
    Kalisz;PL;;Europe/Warsaw;
    Baia Mare;RO;;Europe/Bucharest;
    Coronel Fabriciano;BR;;America/Sao_Paulo;
    Mascara;DZ;;Africa/Algiers;
    Maranguape;BR;;America/Fortaleza;
    Uromi;NG;;Africa/Lagos;
    Katumba;TZ;;Africa/Dar_es_Salaam;
    Móng Cái;VN;;Asia/Bangkok;
    Vila Maria;BR;;America/Sao_Paulo;
    Kanpur Cantonment;IN;;Asia/Kolkata;
    Komatsu;JP;;Asia/Tokyo;
    West Covina;US;California;America/Los_Angeles;
    Enterprise;US;Nevada;America/Los_Angeles;
    Bānsbāria;IN;;Asia/Kolkata;
    Girón;CO;;America/Bogota;
    Baghlān;AF;;Asia/Kabul;
    Muriaé;BR;;America/Sao_Paulo;
    Hanjia;CN;;Asia/Shanghai;
    Trincomalee;LK;;Asia/Colombo;
    La Cité-Limoilou;CA;Quebec;America/Toronto;
    Santiago;PH;;Asia/Manila;
    Taibai;CN;;Asia/Shanghai;
    Vedado;CU;;America/Havana;
    Dagenham;GB;;Europe/London;
    Xuyong;CN;;Asia/Shanghai;
    North Charleston;US;South Carolina;America/New_York;
    Sohar;OM;;Asia/Muscat;
    Nehe;CN;;Asia/Shanghai;
    Abu Gharaq;IQ;;Asia/Baghdad;
    Oktyabrsky;RU;;Asia/Yekaterinburg;
    Tadpatri;IN;;Asia/Kolkata;
    Birnin Kebbi;NG;;Africa/Lagos;
    Santa Cruz;PH;;Asia/Manila;
    Everett;US;Washington;America/Los_Angeles;
    An Nuhūd;SD;;Africa/Khartoum;
    Ŭllyul;KP;;Asia/Pyongyang;
    Hadera;IL;;Asia/Jerusalem;
    Rijeka;HR;;Europe/Zagreb;
    Douliu;TW;;Asia/Taipei;
    Luis Eduardo Magalhães;BR;;America/Bahia;
    Catbalogan;PH;;Asia/Manila;
    College Station;US;Texas;America/Chicago;
    As Salţ;JO;;Asia/Amman;
    Mishima;JP;;Asia/Tokyo;
    Baía Farta;AO;;Africa/Luanda;
    Jalpāiguri;IN;;Asia/Kolkata;
    Jalai Nur;CN;;Asia/Shanghai;
    Tajimi;JP;;Asia/Tokyo;
    Castelar;AR;;America/Argentina/Buenos_Aires;
    Pompano Beach;US;Florida;America/New_York;
    Coronel;CL;;America/Santiago;
    Bacabal;BR;;America/Fortaleza;
    Novo Gama;BR;;America/Sao_Paulo;
    Dusit;TH;;Asia/Bangkok;
    Pishin;PK;;Asia/Karachi;
    Mandurah;AU;Western Australia;Australia/Perth;
    Basingstoke;GB;;Europe/London;
    Bandırma;TR;;Europe/Istanbul;bandirma
    Maidstone;GB;;Europe/London;
    Tieli;CN;;Asia/Shanghai;
    Umm Qaşr;IQ;;Asia/Baghdad;
    Butterworth;MY;;Asia/Kuala_Lumpur;
    Shaping;CN;;Asia/Shanghai;
    Labé;GN;;Africa/Conakry;
    Chālūs;IR;;Asia/Tehran;
    Koszalin;PL;;Europe/Warsaw;
    South Fulton;US;Georgia;America/New_York;
    Bolzano;IT;;Europe/Rome;
    Ubá;BR;;America/Sao_Paulo;
    Sherpur;BD;;Asia/Dhaka;
    Obninsk;RU;;Europe/Moscow;
    Circoiscrizione VI;IT;;Europe/Rome;
    Girardot City;CO;;America/Bogota;
    Koblenz;DE;;Europe/Berlin;
    Itaperuna;BR;;America/Sao_Paulo;
    Siegen;DE;;Europe/Berlin;
    Hirnytskyi;UA;;Europe/Kyiv;
    Mangalagiri;IN;;Asia/Kolkata;
    Taquara;BR;;America/Sao_Paulo;
    Thohoyandou;ZA;;Africa/Johannesburg;
    As Suwayq;OM;;Asia/Muscat;
    Norwalk;US;California;America/Los_Angeles;
    Yên Vinh;VN;;Asia/Bangkok;
    Mitrovicë;XK;;Europe/Belgrade;
    Yevpatoriya;UA;;Europe/Simferopol;
    Pati;ID;;Asia/Jakarta;
    Elista;RU;;Europe/Moscow;
    Dera Murad Jamali;PK;;Asia/Karachi;
    Taungoo;MM;;Asia/Yangon;
    Bedford;GB;;Europe/London;
    Bagong Silangan;PH;;Asia/Manila;
    Kangnyŏng;KP;;Asia/Pyongyang;
    Catia La Mar;VE;;America/Caracas;
    Boulder;US;Colorado;America/Denver;
    Anning;CN;;Asia/Shanghai;
    Ituiutaba;BR;;America/Sao_Paulo;
    Rayong;TH;;Asia/Bangkok;
    Sirte;LY;;Africa/Tripoli;
    Kotri;PK;;Asia/Karachi;
    Cherëmushki;RU;;Europe/Moscow;
    Broken Arrow;US;Oklahoma;America/Chicago;
    Daly City;US;California;America/Los_Angeles;
    Cikarang;ID;;Asia/Jakarta;
    Arlit;NE;;Africa/Niamey;
    Bahārestān;IR;;Asia/Tehran;
    Ba Đồn;VN;;Asia/Bangkok;ba gjon
    Ranebennur;IN;;Asia/Kolkata;
    Longjiang;CN;;Asia/Shanghai;
    Hwado;KR;;Asia/Seoul;
    Buhe;CN;;Asia/Shanghai;
    Hammamet;TN;;Africa/Tunis;
    Pindiga;NG;;Africa/Lagos;
    Berdyansk;UA;;Europe/Kyiv;
    Toufen;TW;;Asia/Taipei;
    Mīāneh;IR;;Asia/Tehran;
    Dakhla;EH;;Africa/El_Aaiun;
    Paniqui;PH;;Asia/Manila;
    Novotroitsk;RU;;Asia/Yekaterinburg;
    Bergisch Gladbach;DE;;Europe/Berlin;
    Rangamati;BD;;Asia/Dhaka;
    Alchevsk;UA;;Europe/Kyiv;
    Sơn La;VN;;Asia/Bangkok;
    Mingachevir;AZ;;Asia/Baku;
    Legnica;PL;;Europe/Warsaw;
    Drammen;NO;;Europe/Oslo;
    Pare;ID;;Asia/Jakarta;
    Tokoza;ZA;;Africa/Johannesburg;
    Balsas;BR;;America/Fortaleza;
    Sydney;CA;Nova Scotia;America/Glace_Bay;
    Derbent;RU;;Europe/Moscow;
    Xinghua;CN;;Asia/Shanghai;
    Khurja;IN;;Asia/Kolkata;
    Mati;PH;;Asia/Manila;
    Arjawinangun;ID;;Asia/Jakarta;
    Le Plateau-Mont-Royal;CA;Quebec;America/Toronto;
    Funchal;PT;;Atlantic/Madeira;
    Kishanganj;IN;;Asia/Kolkata;
    Yautepec;MX;;America/Mexico_City;
    Jataí;BR;;America/Sao_Paulo;
    Sergeli;UZ;;Asia/Tashkent;
    Azare;NG;;Africa/Lagos;
    Nantou;TW;;Asia/Taipei;
    Ipojuca;BR;;America/Recife;
    Lahad Datu;MY;;Asia/Kuching;
    Vila Prudente;BR;;America/Sao_Paulo;
    Subulussalam;ID;;Asia/Jakarta;
    Paragominas;BR;;America/Belem;
    Bukama;CD;;Africa/Lubumbashi;
    Ponnāni;IN;;Asia/Kolkata;
    Tanza;PH;;Asia/Manila;
    Inzai;JP;;Asia/Tokyo;
    Bhairab Bāzār;BD;;Asia/Dhaka;
    Hindaun;IN;;Asia/Kolkata;
    Jamālpur;IN;;Asia/Kolkata;
    Abū Tīj;EG;;Africa/Cairo;
    Coatepeque;GT;;America/Guatemala;
    Baraki;DZ;;Africa/Algiers;
    Robāţ Karīm;IR;;Asia/Tehran;
    'Ākra;IQ;;Asia/Baghdad;
    Sandy Springs;US;Georgia;America/New_York;
    Burbank;US;California;America/Los_Angeles;
    Taling Chan;TH;;Asia/Bangkok;
    San Justo;AR;;America/Argentina/Buenos_Aires;
    Hòa Bình;VN;;Asia/Bangkok;
    Saint-Paul;RE;;Indian/Reunion;
    Ourense;ES;;Europe/Madrid;
    Nāgaur;IN;;Asia/Kolkata;
    Riacho Fundo II;BR;;America/Sao_Paulo;
    Green Bay;US;Wisconsin;America/Chicago;
    Mityana;UG;;Africa/Kampala;
    Jizan;SA;;Asia/Riyadh;
    Texcoco de Mora;MX;;America/Mexico_City;
    Bang Bon;TH;;Asia/Bangkok;
    Nikopol;UA;;Europe/Kyiv;
    Santa Maria;US;California;America/Los_Angeles;
    San Francisco De Borja;PE;;America/Lima;
    Yidu;CN;;Asia/Shanghai;
    Nancy;FR;;Europe/Paris;
    Kuala Krai;MY;;Asia/Kuala_Lumpur;
    Zhonghe;CN;;Asia/Shanghai;
    Universal City;US;California;America/Los_Angeles;
    Puyang Chengguanzhen;CN;;Asia/Shanghai;
    Ikeda;JP;;Asia/Tokyo;
    Waterloo;CA;Ontario;America/Toronto;
    Ambala Sadar;IN;;Asia/Kolkata;
    Chinautla;GT;;America/Guatemala;
    Salzgitter;DE;;Europe/Berlin;
    Ville-Marie;CA;Quebec;America/Toronto;
    Moratalaz;ES;;Europe/Madrid;
    Bhiwadi;IN;;Asia/Kolkata;
    Būndi;IN;;Asia/Kolkata;
    Miryalaguda;IN;;Asia/Kolkata;
    Daxing;CN;;Asia/Shanghai;
    Artur Alvim;BR;;America/Sao_Paulo;
    Assis;BR;;America/Sao_Paulo;
    Santa Cruz do Capibaribe;BR;;America/Recife;
    Yezhou;CN;;Asia/Shanghai;
    Hidalgo del Parral;MX;;America/Chihuahua;
    Saijō;JP;;Asia/Tokyo;
    Jena;DE;;Europe/Berlin;
    Wichita Falls;US;Texas;America/Chicago;
    Brantford;CA;Ontario;America/Toronto;
    Gera;DE;;Europe/Berlin;
    Tuyên Quang;VN;;Asia/Bangkok;
    Ottakring;AT;;Europe/Vienna;
    Al Fāw;IQ;;Asia/Baghdad;
    Angoche;MZ;;Africa/Maputo;
    Depok;ID;;Asia/Jakarta;
    Toride;JP;;Asia/Tokyo;
    Mostar;BA;;Europe/Sarajevo;
    Mazyr;BY;;Europe/Minsk;
    Kamloops;CA;British Columbia;America/Vancouver;
    Mazabuka;ZM;;Africa/Lusaka;
    Lakeland;US;Florida;America/New_York;
    Pozniaky;UA;;Europe/Kyiv;
    Zhezqazghan;KZ;;Asia/Almaty;
    Pailou;CN;;Asia/Shanghai;
    Lo Prado;CL;;America/Santiago;
    Tizi Ouzou;DZ;;Africa/Algiers;
    Pulandian;CN;;Asia/Shanghai;
    Helsingborg;SE;;Europe/Stockholm;
    Abreu e Lima;BR;;America/Recife;
    Kot Addu;PK;;Asia/Karachi;
    Bouaflé;CI;;Africa/Abidjan;
    Kara;TG;;Africa/Lome;
    Clovis;US;California;America/Los_Angeles;
    Kafue;ZM;;Africa/Lusaka;
    Campo Mourão;BR;;America/Sao_Paulo;
    Salaqi;CN;;Asia/Shanghai;
    Kalulushi;ZM;;Africa/Lusaka;
    Lewisville;US;Texas;America/Chicago;
    Oued Zem;MA;;Africa/Casablanca;
    Soyībug;IN;;Asia/Kolkata;
    Kiselëvsk;RU;;Asia/Novokuznetsk;
    Weldiya;ET;;Africa/Addis_Ababa;
    Izmaylovo;RU;;Europe/Moscow;
    Jishu;CN;;Asia/Shanghai;
    El Kelaa des Srarhna;MA;;Africa/Casablanca;
    Séguéla;CI;;Africa/Abidjan;
    Ourinhos;BR;;America/Sao_Paulo;
    Totonicapán;GT;;America/Guatemala;
    Ad-Damir;SD;;Africa/Khartoum;
    Jagtiāl;IN;;Asia/Kolkata;
    Woking;GB;;Europe/London;
    Roorkee;IN;;Asia/Kolkata;
    Edéa;CM;;Africa/Douala;
    Yuxi;CN;;Asia/Shanghai;
    Lincoln;GB;;Europe/London;
    Poá;BR;;America/Sao_Paulo;
    Bashan;CN;;Asia/Shanghai;
    Nkpor;NG;;Africa/Lagos;
    Berbérati;CF;;Africa/Bangui;
    Sangla Hill;PK;;Asia/Karachi;
    Tongren;CN;;Asia/Shanghai;
    Tyler;US;Texas;America/Chicago;
    Male;MV;;Indian/Maldives;mle,maale,ma lei,ma lu,malle,mare
    El Cajon;US;California;America/Los_Angeles;
    Mandaqui;BR;;America/Sao_Paulo;
    Piacenza;IT;;Europe/Rome;
    Gardez;AF;;Asia/Kabul;
    Zhanaozen;KZ;;Asia/Aqtau;
    Gangu Chengguanzhen;CN;;Asia/Shanghai;
    Teziutlan;MX;;America/Mexico_City;
    Kolda;SN;;Africa/Dakar;
    Vila Matilde;BR;;America/Sao_Paulo;
    Udgīr;IN;;Asia/Kolkata;
    San Mateo;US;California;America/Los_Angeles;
    Viseu;PT;;Europe/Lisbon;
    Nagda;IN;;Asia/Kolkata;
    Moers;DE;;Europe/Berlin;
    Brandon;US;Florida;America/New_York;
    Buzău;RO;;Europe/Bucharest;
    Reus;ES;;Europe/Madrid;
    Prabumulih;ID;;Asia/Jakarta;
    Itabaiana;BR;;America/Maceio;
    Francistown;BW;;Africa/Gaborone;
    Isehara;JP;;Asia/Tokyo;
    Queluz;PT;;Europe/Lisbon;
    Betūl;IN;;Asia/Kolkata;
    Chikushino-shi;JP;;Asia/Tokyo;
    Akademicheskoe;RU;;Europe/Moscow;
    Turgutlu;TR;;Europe/Istanbul;
    Lida;BY;;Europe/Minsk;
    Taitung;TW;;Asia/Taipei;
    Kalynivskyi;UA;;Europe/Kyiv;
    San;ML;;Africa/Bamako;
    Jahānābād;IN;;Asia/Kolkata;
    Lethbridge;CA;Alberta;America/Edmonton;
    Cursino;BR;;America/Sao_Paulo;
    Velikiye Luki;RU;;Europe/Moscow;
    Kashipur;IN;;Asia/Kolkata;
    Rialto;US;California;America/Los_Angeles;
    West Bromwich;GB;;Europe/London;
    Ghazīpur;IN;;Asia/Kolkata;
    Tanjung Pandan;ID;;Asia/Jakarta;
    Ikere-Ekiti;NG;;Africa/Lagos;
    Hildesheim;DE;;Europe/Berlin;
    Kharian;PK;;Asia/Karachi;
    Bendigo;AU;Victoria;Australia/Melbourne;
    Rantauprapat;ID;;Asia/Jakarta;
    Chumakivskyi;UA;;Europe/Kyiv;
    Amaravati;IN;;Asia/Kolkata;
    Bogorodskoye;RU;;Europe/Moscow;
    Nkayi;CG;;Africa/Brazzaville;
    Pārsābād;IR;;Asia/Tehran;
    Lahān;NP;;Asia/Kathmandu;
    Liberec;CZ;;Europe/Prague;
    Nagapattinam;IN;;Asia/Kolkata;
    Qurayyat;SA;;Asia/Riyadh;
    Buxar;IN;;Asia/Kolkata;
    Portmore;JM;;America/Jamaica;
    Santa Rosa;AR;;America/Argentina/Salta;
    Palma Soriano;CU;;America/Havana;
    Pushkino;RU;;Europe/Moscow;
    Khushāb;PK;;Asia/Karachi;
    Lafiagi;NG;;Africa/Lagos;
    Caieiras;BR;;America/Sao_Paulo;
    Xincheng;CN;;Asia/Shanghai;
    Lyon 03;FR;;Europe/Paris;
    Pasrur;PK;;Asia/Karachi;
    Belawan;ID;;Asia/Jakarta;
    Pano Aqil;PK;;Asia/Karachi;
    Piatra Neamţ;RO;;Europe/Bucharest;
    Cabudare;VE;;America/Caracas;
    Erlangen;DE;;Europe/Berlin;
    Tepexpan;MX;;America/Mexico_City;
    Tivaouane;SN;;Africa/Dakar;
    Entebbe;UG;;Africa/Kampala;
    Davenport;US;Iowa;America/Chicago;
    Darnah;LY;;Africa/Tripoli;
    Dayrūţ;EG;;Africa/Cairo;
    Whalley;CA;British Columbia;America/Vancouver;
    Edison;US;New Jersey;America/New_York;
    Skhidni Kvartaly;UA;;Europe/Kyiv;
    Curicó;CL;;America/Santiago;
    Kangsŏn;KP;;Asia/Pyongyang;
    La Vega;DO;;America/Santo_Domingo;
    Shāhzādpur;BD;;Asia/Dhaka;
    Tulancingo;MX;;America/Mexico_City;
    Perdizes;BR;;America/Sao_Paulo;
    Yono;JP;;Asia/Tokyo;
    Apatzingán;MX;;America/Mexico_City;
    Hillsboro;US;Oregon;America/Los_Angeles;
    Ciutat Vella;ES;;Europe/Madrid;
    Mormugao;IN;;Asia/Kolkata;
    Seoni;IN;;Asia/Kolkata;
    Shabqadar;PK;;Asia/Karachi;
    Mitte;DE;;Europe/Berlin;
    Sabanalarga;CO;;America/Bogota;
    Jishou;CN;;Asia/Shanghai;
    Ngong;KE;;Africa/Nairobi;
    Francisco Beltrão;BR;;America/Sao_Paulo;
    Artëm;RU;;Asia/Vladivostok;
    Sebeta;ET;;Africa/Addis_Ababa;
    Tsuyama;JP;;Asia/Tokyo;
    Limerick;IE;;Europe/Dublin;
    Aurangābād;IN;;Asia/Kolkata;
    Lampa;CL;;America/Santiago;
    Sungai Penuh;ID;;Asia/Jakarta;
    Ukhta;RU;;Europe/Moscow;
    Japeri;BR;;America/Sao_Paulo;
    Nakhon Si Thammarat;TH;;Asia/Bangkok;
    Putatan;PH;;Asia/Manila;
    Shuifu;CN;;Asia/Shanghai;
    Kani;JP;;Asia/Tokyo;
    Ōnojō;JP;;Asia/Tokyo;
    Kot Radha Kishan;PK;;Asia/Karachi;
    Al Jumayl;LY;;Africa/Tripoli;
    Maldonado;UY;;America/Montevideo;
    Shchukino;RU;;Europe/Moscow;
    Brateyevo;RU;;Europe/Moscow;
    Venlo;NL;;Europe/Amsterdam;
    Mairiporã;BR;;America/Sao_Paulo;
    Novara;IT;;Europe/Rome;
    Shūshtar;IR;;Asia/Tehran;
    Wilmersdorf;DE;;Europe/Berlin;
    Al-Musayab;IQ;;Asia/Baghdad;
    Pôr do Sol;BR;;America/Sao_Paulo;
    Parintins;BR;;America/Manaus;
    Hedong;CN;;Asia/Shanghai;
    Hinganghāt;IN;;Asia/Kolkata;
    Zonguldak;TR;;Europe/Istanbul;
    Iğdır;TR;;Europe/Istanbul;igdir
    Kawachi-Nagano;JP;;Asia/Tokyo;
    Eastbourne;GB;;Europe/London;
    Dhamtari;IN;;Asia/Kolkata;
    Delta;CA;British Columbia;America/Vancouver;
    Orsha;BY;;Europe/Minsk;
    Worcester;GB;;Europe/London;
    Las Cruces;US;New Mexico;America/Denver;
    Székesfehérvár;HU;;Europe/Budapest;
    Lagarto;BR;;America/Maceio;
    Kindrativskyi;UA;;Europe/Kyiv;
    Bath;GB;;Europe/London;
    Sidi Slimane;MA;;Africa/Casablanca;
    Leme;BR;;America/Sao_Paulo;
    Iida;JP;;Asia/Tokyo;
    Los Puertos de Altagracia;VE;;America/Caracas;
    South Bend;US;Indiana;America/Indiana/Indianapolis;
    Kansk;RU;;Asia/Krasnoyarsk;
    Chilliwack;CA;British Columbia;America/Vancouver;
    Queenstown Estate;SG;;Asia/Singapore;
    Argenteuil;FR;;Europe/Paris;
    Khanty-Mansiysk;RU;;Asia/Yekaterinburg;
    Isulan;PH;;Asia/Manila;
    Itaim Bibi;BR;;America/Sao_Paulo;
    Mbaké;SN;;Africa/Dakar;
    Pavlohrad;UA;;Europe/Kyiv;
    Simmering;AT;;Europe/Vienna;
    Burayu;ET;;Africa/Addis_Ababa;
    Chilakalūrupet;IN;;Asia/Kolkata;
    Malappuram;IN;;Asia/Kolkata;
    Ébolowa;CM;;Africa/Douala;
    Dartmouth;CA;Nova Scotia;America/Halifax;
    Orihuela;ES;;Europe/Madrid;
    Kallang;SG;;Asia/Singapore;
    Sangju;KR;;Asia/Seoul;
    Perling;MY;;Asia/Kuala_Lumpur;
    Albany;US;New York;America/New_York;
    São Cristóvão;BR;;America/Maceio;
    Medina Estates;GH;;Africa/Accra;
    Chakwal;PK;;Asia/Karachi;
    Ngã Bảy;VN;;Asia/Ho_Chi_Minh;
    Gillingham;GB;;Europe/London;
    Suruç;TR;;Europe/Istanbul;
    Huacheng;CN;;Asia/Shanghai;
    Ocaña;CO;;America/Bogota;
    Hồng Ngự;VN;;Asia/Ho_Chi_Minh;
    Daoukro;CI;;Africa/Abidjan;
    Tokuyama;JP;;Asia/Tokyo;
    Ţimā;EG;;Africa/Cairo;
    Donghae City;KR;;Asia/Seoul;
    Standerton;ZA;;Africa/Johannesburg;
    Kanoya;JP;;Asia/Tokyo;
    Mokopane;ZA;;Africa/Johannesburg;
    Dikirnis;EG;;Africa/Cairo;
    New Bedford;US;Massachusetts;America/New_York;
    Lāhījān;IR;;Asia/Tehran;
    Leuven;BE;;Europe/Brussels;
    Mezhdurechensk;RU;;Asia/Novokuznetsk;
    Bānswāra;IN;;Asia/Kolkata;
    Jolo;PH;;Asia/Manila;
    Ryazanskiy;RU;;Europe/Moscow;
    Novyye Cherëmushki;RU;;Europe/Moscow;
    Elbasan;AL;;Europe/Tirane;
    Pechersk;UA;;Europe/Kyiv;
    Ijok;MY;;Asia/Kuala_Lumpur;
    Vista;US;California;America/Los_Angeles;
    Davie;US;Florida;America/New_York;
    Errachidia;MA;;Africa/Casablanca;
    Twifu Praso;GH;;Africa/Accra;
    Red Deer;CA;Alberta;America/Edmonton;
    Solikamsk;RU;;Asia/Yekaterinburg;
    El Progreso;HN;;America/Tegucigalpa;
    Chirmiri;IN;;Asia/Kolkata;
    Barra do Piraí;BR;;America/Sao_Paulo;
    Chikusei;JP;;Asia/Tokyo;
    Sungailiat;ID;;Asia/Jakarta;
    Arezzo;IT;;Europe/Rome;
    Újpest;HU;;Europe/Budapest;
    Calasiao;PH;;Asia/Manila;
    Glazov;RU;;Europe/Samara;
    Rosarito;MX;;America/Tijuana;
    Ahar;IR;;Asia/Tehran;
    Kallithéa;GR;;Europe/Athens;
    Juan Díaz;PA;;America/Panama;
    Yên Bái;VN;;Asia/Bangkok;
    Grogol;ID;;Asia/Jakarta;
    Nāḩiyat al Iskandarīyah;IQ;;Asia/Baghdad;
    Puerto Barrios;GT;;America/Guatemala;
    Bakwa;CD;;Africa/Lubumbashi;
    Itārsi;IN;;Asia/Kolkata;
    Chinatown;US;California;America/Los_Angeles;
    Votuporanga;BR;;America/Sao_Paulo;
    Si Maha Phot;TH;;Asia/Bangkok;
    Hà Tiên;VN;;Asia/Ho_Chi_Minh;
    Oleksiyivka;UA;;Europe/Kyiv;
    Masjed Soleymān;IR;;Asia/Tehran;
    Los Rastrojos;VE;;America/Caracas;
    Vasco da Gama;IN;;Asia/Kolkata;
    Torbat-e Jām;IR;;Asia/Tehran;
    Thākurgaon;BD;;Asia/Dhaka;
    Barakaldo;ES;;Europe/Madrid;
    Oleksandrivskyi;UA;;Europe/Kyiv;
    Ermelo;ZA;;Africa/Johannesburg;
    Linxi;CN;;Asia/Shanghai;
    Klagenfurt am Wörthersee;AT;;Europe/Vienna;klagenfurt am woerthersee
    Tiébo;SN;;Africa/Dakar;
    Gangtok;IN;;Asia/Kolkata;
    Datia;IN;;Asia/Kolkata;
    Sakado;JP;;Asia/Tokyo;
    Sakata;JP;;Asia/Tokyo;
    Ust’-Ilimsk;RU;;Asia/Irkutsk;
    Girona;ES;;Europe/Madrid;
    Renton;US;Washington;America/Los_Angeles;
    Chust;UZ;;Asia/Tashkent;
    Kalmunai;LK;;Asia/Colombo;
    Udine;IT;;Europe/Rome;
    Xinzhai;CN;;Asia/Shanghai;
    Phagwāra;IN;;Asia/Kolkata;
    Izumisano;JP;;Asia/Tokyo;
    Trier;DE;;Europe/Berlin;
    Ginowan;JP;;Asia/Tokyo;
    Inda Silasē;ET;;Africa/Addis_Ababa;
    Negara;ID;;Asia/Makassar;
    Caçapava;BR;;America/Sao_Paulo;
    Qaşr Bin Ghashīr;LY;;Africa/Tripoli;
    Renala Khurd;PK;;Asia/Karachi;
    Punta Cana;DO;;America/Santo_Domingo;
    Roanoke;US;Virginia;America/New_York;
    Sino-Singapore Tianjin Eco-city;CN;;Asia/Shanghai;
    Sabt Alalayah;SA;;Asia/Riyadh;
    Raja Jang;PK;;Asia/Karachi;
    Model Town;PK;;Asia/Karachi;
    Bandar Mahkota Cheras;MY;;Asia/Kuala_Lumpur;
    Sumedang Utara;ID;;Asia/Jakarta;
    Sentul;MY;;Asia/Kuala_Lumpur;
    Yanjia;CN;;Asia/Shanghai;
    Kangding;CN;;Asia/Shanghai;
    P’yŏngsŏng;KP;;Asia/Pyongyang;
    Nyagatare;RW;;Africa/Kigali;
    Suifenhe;CN;;Asia/Shanghai;
    Tājūrā’;LY;;Africa/Tripoli;
    Alasia;NG;;Africa/Lagos;
    Sakiet ez Zit;TN;;Africa/Tunis;
    Jaffa;IL;;Asia/Jerusalem;
    Subotica;RS;;Europe/Belgrade;
    Alamar;CU;;America/Havana;
    Tekstil’shchiki;RU;;Europe/Moscow;
    Shahrak-e Pardīsān;IR;;Asia/Tehran;
    Becontree;GB;;Europe/London;
    Airoli;IN;;Asia/Kolkata;
    Colonia Lindavista;MX;;America/Mexico_City;
    Seri Manjung;MY;;Asia/Kuala_Lumpur;
    Thimphu;BT;;Asia/Thimphu;tempu,thimbu,thimfou,thimpago,thimphou,thimpu,timbu,timbuo,timfou,timfu,timphu,timpu,tkhimpkhu,thim phu,thiphu,thymphw,ting bu,tinpu,tymfw,tymfww,tympw
    Bridgetown;BB;;America/Barbados;bgi,bridzhtaun,bridztaun,bridztaunas,brigtauno,the bridge town,beulijitaun,brydj tawn,bu li qi dun,burijjitaun
    Nouméa;NC;;Pacific/Noumea;nou,nomea,numea,numeja,numeo,port de france,nu me xa,nu mei a,numiya,nwmya
    Fort-de-France;MQ;;America/Martinique;arx gallica,fdf,fod fwans,for de frans,for de fransas,for-de-frans,for-nte-frans,fordefransa,fort royal,fort royale,fort de france,fort-de-frans,fort-deh-frans,le fort-de-france,f xr-dex-fr xngs,fa lan xi bao,fwr dw frans,fwr-dw-frans,phorta-de-phransa,pirancuk kottai,poleudeupeulangseu,por-de-pransi
    Suva;FJ;;Pacific/Fiji;suv,souba,souva,sufa,suva city,suvae,suvo,suwa,cuva,su wa,suba,subha,swbh,swfa,swwa
    Luxembourg;LU;;Europe/Luxembourg;bandar luxembourg,ciudad de luxemburgo,ciutat de luxemburg,dinas lwcsembwrg,lux,letzebuerg,letzeburg,liksanbou,liuksemburgas,ljuksemburg,louxemvourgo,lucemburk,lucilinburhuc,lucsamburg,lucsemburg,lueksemburg,lueksemburq,luessemburgh,luksambuur,luksemboarch,luksembourg,luksemburg,luksemburga,luksemburgo,luksemburgu,luksimbur,lungsod ng luksemburgo,lusenburgo,lussemborgh,lussemburgo,lussemburgu,lussimbork veye,luxemboerg,luxemborg,luxemborj,luxembourg city,luxembourg by,luxemburg,luxemburgo,luxemburgum,luxembuurich,luxenburgo,luksemburq,lussemburgh,rakapuo,stad letzebuerg,stadt luxemburg,ville de luxembourg,lak sem beirk,lakcampark,lakjhembarga,lksmbrg,lu sen bao cheng,lu sen bao shi,lugsembuleukeu,luksemaburga,luksemburgi,lwksmbwrgh,lwkzambwrg,lwqsmbwrg,rukusenburuku
    Mbabane;SZ;;Africa/Mbabane;embabane,mabane,mbaban,mbabaneh,mbabano,mpampane,qmn,ababane,ambabane,ambabany,eumbabane,impapan,mbabanh,mbabyn,mbbnh,mo ba ben,mubabane,xam ba bane
    Moroni;KM;;Indian/Comoro;maroni,moronio,moronis,morony,muruni,yva,mo luo ni,mo ro ni,moloni,mwrwny
    Gitega;BI;;Africa/Bujumbura;gid,gitege,kitega
    Bandar Seri Begawan;BN;;Asia/Brunei;bwn,banda seri,bandar seri begauan,bandar seri begavan,bandar seri begavanas,bandar sery begawan,bandar-seri-begavan,bandar-seri-begavano,bandar-sery-begavan,bandarseribegavana,brunei,brunei town,bruni,mpantar seri mpenkaban,badara seri begavana,ban dar se ribe ka wan,bandaleuseulibeugawan,bandar seri bagevan,bandar-seri-begavani,bandara seri begavana,bandara sri bagavana,bandarusuribugawan,bndr sry bgawan,bndr sry bkawan,bndr sry bygwan,pantar ceri pekavan,si li ba jia wan,si li ba jia wan shi,sry bgawan
    Cayenne;GF;;America/Cayenne;cay,caiena,caienna,cajen-a,cajena,cayena,cayene,kaena,kaenna,kagien,kajen,kajena,kajenna,kajennae,kajenneh,kajeno,kayen,kayene,kayenna,kai yun,kaiyana,kayena,kayn,kayyn
    Kuwait City;KW;;Asia/Kuwait;al kuwait,al kuwayt,al-kuwait,ciudad de kuwait,kwi,koeweit,kota kuwait,koveyit,koweit,kuvaeyt,kuvajt,kuvajto,kuvajturbo,kuveitas,kuvayt,kuwait,kuwait stad,kuwait by,kuwait-stadt,kuwait-urbo,kuwayt,kuweit,kuwejt,madinat al kuwayt,madinat al-kuwait,pole tou koubeit,aalkuayt,ke wei te shi,khuwet si ti,kuueto shi,kuweiteu,kuweiteusiti,kwwyt syty,mdyntalkwyt
    Honiara;SB;;Pacific/Guadalcanal;hir,honiaro,khoniara,oniara,ho ni xa ra,honiala,huo ni ya la,hwnyara
    Mamoudzou;YT;;Indian/Mayotte;mambutzou,mamoutzou,mamudzu,mamutzu,mamuju
    São Tomé;ST;;Africa/Sao_Tome;saint anna de chaves,salazar,san tomas,san tome,san-tameh,san-tome,santo tome,santome,sao thome,sao tomee,sao-tomeo,soeo tome,svaety tomas,svaty tomas,soo tome,tms,urbs sancti thomae,cavo tome,sangtume,savea team,saw twmy,saywtwmh,sea tu me,sheng duo mei
    Saint John’s;AG;;America/Antigua;saint john,san gioan,san xuan,sankta johano,sant-johns,sen jaan,sen jons,sent cons,sent dzonsas,sent tzons,sent-dzhons,st johns,seinteujonseu,sentojonzu,sheng yue han,sheng yue han shi
    Port of Spain;TT;;America/Port_of_Spain;acalquixohuayan caxtillan,city of port-of-spain,pos,po of espay,port of spein,port of speinas,port of spejn,port of speyn,port oph spein,port ov spejn,port uf spejn,port-of-spejn,port-au-spain,port-of-spain,port-of-spein,port-of-speyn,porthladd sbaen,porto espana,portofspeina,portospeno,portu de spania,puerto espana,bwrt awf sbyn,phxrt-xxf-spen,porata afa sapena,port ahp speyn,porta aba spena,porta opha spena,poteu obeu seupein,poteuobeuseupein,potoobusupein,prt aw aspayn,xi ban ya gang
    Saipan;MP;;Pacific/Saipan;spn,sajpan
    Apia;WS;;Pacific/Apia;apw,apiae,apija,apio,apiya,a pi ya,abya,appiya,apya,xa pi xa
    Tarawa;KI;;Pacific/Tarawa;juzhnaja tarava,south tarawa,sued-tarawa,sud-tarawa,trw,tarava,tarawa sud,tarawa do sul,tarawa-sud,zuid-tarawa,namtalawa,sauseutalawa,talawa
    Banjul;GM;;Africa/Banjul;bjl,bandzhul,bandzul,bandzula,bandzulis,banjoul,banjulo,banyul,banzhul,bathurst,bathurstopolis,mpanzoul,bajula,ban cul,ban zhu,ban zhu er,banjula,banjuli,banjuru,banjwl,bngwl,pancul
    Port-Vila;VU;;Pacific/Efate;bila,fila,port fila,port vila,vli,vila,poteubilla,potobira,pwrt wylh,wei la gang
    Monaco;MC;;Europe/Monaco;mcm,monako,munegu
    Oranjestad;AW;;America/Aruba;oranestad,oraniestat,oranjestad pa aruba,oranjestadas,oranjestade,oranjestado,oranjested,playa,ao la nie si ta de,awrnjstad,olanyeseutateu,oraniesutaddo,oraniyecuttatu,oranjestada,xo ran yes tad
    George Town;KY;;America/Cayman;corctaun,dzhordzh taun,dzhordzhtaun,dzordz taun,dzordztaun,dzordztaunas,gcm,george town pa caymanoyane,george town pa caymanøyane,georgetown,georgurbo,tzortz taoun,cxrc thawn,jarj tavun,jojitaun,jwrj tawn,qiao zhi dui,qiao zhi dun
    Saint Helier;JE;;Europe/Jersey;jer,saint-helier,st helier,seinteuhellieo
    Gibraltar;GI;;Europe/Gibraltar;calpe,cebelitarik,cebelitarık,djibraltar,gib,gibbilterra,gibilterra,gibraltaras,gibraltaro,kamaka,xibraltar,gybrltr,jbl tarq,jibeulolteo,jiburarutaru,mhmyt jbl tarq,zhi bu luo tuo
    Papeete;PF;;Pacific/Tahiti;ppt,papeehte,papeehteh,papeiti,papete,papiete,papiti,papito,vaiete,babyty,pa pe xe te,pa pi ti,papyth
    Douglas;IM;;Europe/Isle_of_Man;daglas,daglasa,daglasas,daglaso,doolish,douglas pa isle of man,douglas  isle of man,dubh lios,duglas,duqlas,ntanklas,port douglas,dagalasa,dagurasu,daklas,dao ge la si,deogeulleoseu,duglasi,dwghlas,dwglas,taklacu
    Majuro;MH;;Pacific/Majuro;maj,madzhuro,majur,mazouro,majulo
    Kingstown;VC;;America/St_Vincent;kingstaun,kingstauna,kingstaunas,kingstauno,kinqstaun,svd,jin si dui,khing s thawn,kincutavun,kingseutaun,kingusutaun,kynghstawn,kyngztawn
    Victoria;SC;;Indian/Mahe;biktoria,fiktoria,mahe,port victoria,victoria pa seychellane,viktori,viktoria,viktorii,viktorija,viktorio,viktoriya,viktorya,viktoryja,wiktoria,bigtolia,fyktwrya,vhiktoriya,vuikutoria,wei duo li ya,wiktxreiy,wyktwrya,wyqtwryh
    Nuku‘alofa;TO;;Pacific/Tongatapu;niukalofa,noukoualopha,nucualofa,nukalofa,nukualofa,nukualofo,tbu,nu ku a luo fa,nu kuxalofa,nukuallopa,nukuarofa
    Andorra la Vella;AD;;Europe/Andorra;alv,ando-la-vyey,andora,andora la vela,andora la velja,andoro malnova,andorra,andorra tuan,andorra a vella,andorra la biella,andorra la vielha,andorra-a-velha,andorra-la-vielye,andorre-la-vieille,an dao er cheng,andolalabeya,andwra la fyla
    Castries;LC;;America/St_Lucia;kastri,kastrijs,kastris,kastrizo,kastry,kastrys,port castries,ka si te li,kaeseuteuliseu,kasatarisa,kasutorizu,kestrijha,qstryz
    Charlotte Amalie;VI;;America/St_Thomas;amalienborg,amalienburg,carlota amalia,carlotamalio,charlotte amalia,charlotte amalie pa dei amerikanske jomfruoyane,charlotte amalie pa dei amerikanske jomfruøyane,di dorp,dorp,het dorp,saint thomas,saint thomas city,sanct thomas,sarlot amali,sarlote amalija,sarlotta amaliya,savan,scharlotte amelia,sharlot amali,sharlota amalija,sharlota-amalija,sharlotta-amalija,tap house,tap hus,taphuis,taphus,taphuus,taphys,tappus,wirtshaus,zapfhaus,charlxttxa mali,sarlata ameli,sharlwt amaly,syalleos-amallie,xia luo te a ma li ya
    Roseau;DM;;America/Dominica;charlotte town,dcb,razo,roseo,rozo,lojo,luo suo,ro so,rwsw,rwzw,uroco
    Saint Peter Port;GG;;Europe/Guernsey;gci,saint pierre port,saint-pierre-port,sanktapetrurbo,sejnt pitur port,sent piter port,sent piter portas,sent-pitehr-port,sent-piter-port,sentpiterporta,st peter port,san bytr bwrt,seinteupiteopoteu,sent pi texr phxrt,sheng bi de gang,sn ptr pwrt,snt pytr pwrt
    Nuuk;GL;;America/Nuuk;goh,godhopa,godthaab,godthab,nououk,nuk,nuka,nukas,nuko,nuuks,nu ke,nukeu,nuku,nwk
    Belmopan;BZ;;America/Belize;bcv,belmopana,belmopanas,belmopano,belmopanum,hattieville,mopan,mpelmopan,bailamopana,bei er mo bang,bei er mo pan,berumopan,blmwban,blmwpan,blmwpn,bylmwpan,pelmoppan
    Avarua;CK;;Pacific/Rarotonga;avaroua,avaruo,rar,a wa lu a,abalua,abarua,avaruva,awarwa,awarya,xa wa raw
    Tórshavn;FO;;Atlantic/Faroe;havn,thorshoefn,thunreshaefen,thori portus,thorshavn,torsavno,torschavn,torsgavn,torshamn,torshaunas,torshgavn,torshkhavn,torskhaun,torskhavn,tourshavna,lei shen gang,thxrs hea n,toleuseuhaun,tosuhaun,tuo er si gang,twshhafn,twshhawn,þunreshæfen,þorshofn
    Basseterre;KN;;America/St_Kitts;basse terre town,baste,bastehr,baster,bastera,basteras,bastero,mpaster,skb,ba si te er,basetera,baseteru,baseuteleu,bastyr,basytyr,pacettere
    Pago Pago;AS;;Pacific/Pago_Pago;ppg,paga-paga,pago-pago,pagopago,panko panko,paqo paqo,baghw baghw,pa guo pa guo,pa ko pa ko,pagw pagw,pako pako,pango pango
    Basse-Terre;GP;;America/Guadeloupe;bbr,bas ter,bas teras,bas-tehr,bas-ter,bas-tero,bassa-terra,basse terre,bastera,ba si te er,bas-tr,bas-tyr,base-tera,baseuteleu,basuteru,paster
    Mariehamn;AX;;Europe/Mariehamn;mhq,maarianhamina,marianhamina,mariankhamina,mariehameena,mariekhamn,mariuhoefn,mariyekhamn,marrianhamina,mariuhofn,malieham,mariehamun
    Kralendijk;BQ;;America/Kralendijk;kralendajk,kralendehjk,kralendeikas,kralendejk,kralendiyk,kralentik,playa,ke la lun dai ke,keulallendeikeu,kralndyk,kralyndayk,kurarendaiku
    Road Town;VG;;America/Tortola;rod taunas,rod-taun,rod-tauno,roount taoun,roud taun,lodeutaun,luo de cheng,rodotaun,rotu tavun,rwd tawn
    Saint George's;GD;;America/Grenada;fort royal,georgetown,grenada city,lewis,port louis,port royal,saint george,saint-georges,sent dzordzas,sent tzortzes,sent-dzhorzhes,st georges,seinteujojiseu,sentojojizu
    Palikir;FM;;Pacific/Pohnpei;palakir,palikyras,palirik,pallikir,pa li ji er,pa liki r,pallikileu,parikiru,plyqyr
    Valletta;MT;;Europe/Malta;a valeta,a valletta,baleta,baletta,la valet,la valeta,la valeto,la valetta,la valette,la valletta,la-valeto,mla,vaileite,valeta,valetta,valleta,vallett,valletta osh,vallettae,waleta,balleta,baretta,bhaleta,bhalletta,falyta,hua lie ta,valaita,valerra,vheleta,wa lai ta,wal let ta,walta,wlth,ła vałeta
    Funafuti;TV;;Pacific/Funafuti;fun,fongafale,phounaphouti,punaputi
    Saint-Pierre;PM;;America/Miquelon;fsp,saint pierre,st pierre,saengpieleu,sæng pi yær
    Gustavia;BL;;America/St_Barthelemy;goustavia,gustaf,gustavi,gustavija,gustavio,guthavia,qustaviya,guseutabia,gustavhiya,gusutabia,gwiseutabia,gwstawya,ju si ta wei ya,ku s ta wi ya,kucutaviya
    Marigot;MF;;America/Marigot;msb,marigo,marigoto,marinko,mariqo,marygo,xcj,ma li ge,ma ri ko,maligas,maligo,marikat,marygw
    Vaduz;LI;;Europe/Vaduz;bantouz,qvu,vaduc,vaducas,vaduzo,fadoutsu,paducheu,vadutsi,wa dou zi
    San Marino;SM;;Europe/San_Marino;agios marinos,altepetl san marino,cathair san mairine,ceety o san marino,cidade de san marino,cita e san marino,citad da san marino,citta di san marino,city of san marino,ciuda de san marino,ciudad de san marino,ciutat de san marino,civitas sancti marini,dinas san marino,ilu san marino,ker san marino,orasul san marino,saint-marin,san marinas,san marino citta,san marino by,san marino i san marino,san marino sehri,san marins,san-marino,san-maryna,sanmarino,sant marin,sao marino,sen maren,sita de san marin,sita ed san marin,stadt san marino,thanh pho san marino,ville de saint-marin,ceyint marino nakaram,san ma ri no,san marynw almdynt,sanmalino,sanmarino shi,sheng ma li nuo,sheng ma lian nu cheng,sn marynw,sn mrynw
    Cockburn Town;TC;;America/Grand_Turk;kobern taun,kobern taunas,kobern-taun,kokburn taun,kokburno,kokmpern taoun,kakpern nakaram,ke bo en cheng,kh xk beir ntha wn,kobeontaun,kokkubantaun,kwk brn tawn  bahama
    Longyearbyen;SJ;;Arctic/Longyearbyen;lyr,longijur,longir,longjerbiene,longjir,longjirbjuen osh,longjyrbienas,longyearbyur,lonqyirbyuen,lang yi er cheng,langayrbyn,langyrbyn,lanyiyarpiyan,long-ieobien,long-wiealeubwien,longiri,lwnghyarbyn,lwngyyrbyn,lwnqyyrbyn,lxng yeiy r beiyn,ronguierubin
    Stanley;FK;;Atlantic/Stanley;psy,port stanley,port stenli,port stenlis,port-stehnli,port-stenli,puerto argentino,puerto stanley,stanlef,stanlejo,stanley harbour,stehnli,stenli,stenlis,astnly  jzayr falklnd,icutanli,porta stenli,seutaenli,si tan li,si tan li gang,stanly,stnly,sutanre,sutanri
    The Valley;AI;;America/Anguilla;de balei,el valle,la-valo,vali,valis,valley,valli,bare,d wly,deobaelli,dy wyly,ti velli,wa li
    Ciudad de la Paz;GQ;;Africa/Malabo;cidade da paz,ciudad de le paz,oyala,sijudad de la paz,siudad de la pas,syudad de la pas,thioudad nte la path,la ba si cheng,sywdad dlapaz,sywdad dy la baz
    Philipsburg;SX;;America/Lower_Princes;filipsburg,filipsburga,filipsburgas,filipsburq,great bay,philippoburgum,fei li pu si bao,fi lipsburkh,firippusuburufu,flpsbrg,fylybsbwrj,fylypsbwrg  synt martn,fylypsbwrng,pilipcuparku,pillibseubwileuheu,pylypsbwrg
    Flying Fish Cove;CX;;Indian/Christmas;flain-fish-kouv,flaing fish kouv,flajing fish kouv,flajing-fish-kouv,flayinq fis kouv,kampong,the settlement,fei yu wan,flay xing fich khof,flayngh fysh kwf,flayyng fsh kww,peullaingpisikobeu,pilaiyin pis kov,plaing-pishi
    Mata-Utu;WF;;Pacific/Wallis;mata utu,mata-outou,matauto,matautu,ma ta wu tu,mata-atw,mata-awtw,mata-xu tu,matautou
    Yaren;NR;;Pacific/Nauru;giaren,inu,jarehn,jaren,jarena,jarenas,jareno,makwa,moqua,yaren district,yareni ringkond,dahyt yaryn,iareni,ya lun qu,ya ren,yalen gu,yaren de qu,yaren mavattam,yarn
    Hagåtña;GU;;Pacific/Guam;agadna,agana,agania,aganija,aganja,agano,aguana,akashi,ankana,city of ignacio de agana,city of saint ignacio de agana,ciudad de san ignacio de agana,hagadna,haqatna,jagatna,khagatna,a jia ni ya,akatna,ha katya,hagania,hagasnya,hagatnya,haghatnya
    Hamilton;BM;;Atlantic/Bermuda;bda,chamilton,hamilton pa bermuda,hamiltonas,hamiltono,khamilton,khamiltun,amiltan,ha mi er dun,haemilteon,hamiruton,hamyltwn,hemiltana,hmyltwn
    Kingston;NF;;Pacific/Norfolk;kingston pa norfolkoya,kingston pa norfolkøya,kingstona,kingstonas,kingstono,kingstun,kinqston,pasjolak kingstan,jin si dui,khing s tan,kincutan,kingseuteon,kingstana,kingusuton,kynghstwn,kyngstwn
    Vatican City;VA;;Europe/Vatican;acqua santa,citta del vaticano,ciudad del vaticano,etat de la cite du vatican,grad vatikan,staat vatikanstadt,staat der vatikanstadt,vaticaan-stad,vatican,vatican city state,vaticano,vatikan,vatikanas,vatikanstaden,vatikanstadt,batikan,batikan si
    Jamestown;SH;;Atlantic/St_Helena;ceymstaun,dzeimstauna,dzeimstaunas,dzejmstaun,dzhehjmstaun,dzhejmstaun,hle,iacobopolis,jamestauno,tzeimstaoun,zhejmstaun,cems thawn,jeimseutaun,jemstavun,jemuzutaun,jyms tawn,jymztawn  synt hlyna,zhan mu si dui
    Alofi;NU;;Pacific/Niue;alofis,alofo,pasjolak alofi,a luo fei,alaphi,allopi,alophi,alopi,alwfy,arofi,xalofi
    West Island;CC;;Indian/Cocos;isla oeste,weseuteu seom
    Adamstown;PN;;Pacific/Pitcairn;adams town,adamstaun,adamstaunas,adamstauno,antamstaoun,adamusutaun,admztawn,admztwn  pytkrn ayslnd,aedeomseutaun,atamstavun,ya dang si dui
    Port-aux-Français;TF;;Indian/Kerguelen;port o franse,port-o-franse,port-o-franseh,portofranse,fa lan xi gang,poleutopeulangsye,porutofuranse
    Grytviken;GS;;Atlantic/South_Georgia;gritviken,griutvikenas,grjutviken,grutviken,qryotviken,geuliteubiken,gritavikena,grytwwyqn,gu li de wei ken,guritobiken,krit wi khen
    Plymouth;MS;;America/Montserrat;plimouth,plimut,plimutas,plimuto,plymouth pa montserrat,blymwth,peullimeoseu,phli math,plymwt,pu li mao si,purimasu
    Ngerulmud;PW;;Pacific/Palau;eung-gelulmudeu
    """
}
