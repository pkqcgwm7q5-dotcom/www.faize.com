<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>www.faiz.com</title>
<link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=DM+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
:root{
--bg:#000000;--bg2:#0a0a0a;--bg3:#141414;--bg4:#1c1c1c;--bg5:#252525;
--fg:#e0e0e0;--fg2:#999999;--fg3:#555555;
--accent:#00a884;--accent2:#00c49a;--accent-glow:rgba(0,168,132,.06);
--border:#1a1a1a;--border2:#222222;
--sent:#005c4b;--recv:#141414;
--topbar:rgba(10,10,10,.95);
--chat-bg:#000000;
--red:#ff3333;
}
*{margin:0;padding:0;box-sizing:border-box;}
html,body{height:100%;overflow:hidden;}
body{font-family:'DM Sans',sans-serif;background:var(--bg);color:var(--fg);}
::-webkit-scrollbar{width:4px;}
::-webkit-scrollbar-thumb{background:var(--bg4);border-radius:4px;}
input,textarea,button{font-family:'DM Sans',sans-serif;}

/* ===== PAGES ===== */
.page{position:fixed;inset:0;z-index:10;transition:opacity .4s,visibility .4s;}
.page.off{opacity:0;visibility:hidden;pointer-events:none;}

/* ===== LOGIN ===== */
#loginPage{display:flex;align-items:center;justify-content:center;background:var(--bg);}
.lp-glow{position:fixed;top:-200px;right:-200px;width:500px;height:500px;background:radial-gradient(circle,rgba(0,168,132,.07),transparent 70%);pointer-events:none;}
.lp-glow2{position:fixed;bottom:-200px;left:-200px;width:400px;height:400px;background:radial-gradient(circle,rgba(0,168,132,.04),transparent 70%);pointer-events:none;}
.lp-card{width:420px;max-width:92vw;background:var(--bg2);border:1px solid var(--border);border-radius:16px;padding:36px 30px;position:relative;z-index:2;}
.lp-head{display:flex;align-items:center;gap:10px;margin-bottom:4px;}
.lp-head i{font-size:26px;color:var(--accent);}
.lp-head span{font-family:'Space Grotesk',sans-serif;font-size:26px;font-weight:700;color:var(--fg);}
.lp-sub{color:var(--fg3);font-size:13px;margin-bottom:28px;}
.fg{margin-bottom:14px;}
.fg label{display:block;font-size:11px;font-weight:700;color:var(--fg3);margin-bottom:5px;text-transform:uppercase;letter-spacing:.5px;}
.fgi{position:relative;}
.fgi input{width:100%;padding:11px 12px 11px 38px;border-radius:8px;border:1px solid var(--border);background:var(--bg3);color:var(--fg);font-size:13px;outline:none;transition:border-color .2s;}
.fgi input:focus{border-color:var(--accent);}
.fgi input::placeholder{color:var(--fg3);}
.fgi>.fi{position:absolute;left:12px;top:50%;transform:translateY(-50%);color:var(--fg3);font-size:13px;pointer-events:none;}
.fe{font-size:11px;color:var(--red);margin-top:3px;display:none;}
.fe.show{display:block;}
.pwt{position:absolute;right:8px;top:50%;transform:translateY(-50%);background:none;border:none;color:var(--fg3);cursor:pointer;font-size:12px;padding:4px;}
.pwt:hover{color:var(--accent);}
.lp-btn{width:100%;padding:12px;border-radius:8px;border:none;background:var(--accent);color:#fff;font-size:14px;font-weight:700;cursor:pointer;transition:all .2s;margin-top:6px;}
.lp-btn:hover{background:var(--accent2);}
.lp-btn:active{transform:scale(.98);}
.lp-hint{background:var(--bg3);border:1px solid var(--border);border-radius:8px;padding:9px 12px;font-size:11.5px;color:var(--fg2);display:flex;align-items:center;gap:8px;margin-bottom:14px;}
.lp-hint i{color:var(--accent);font-size:14px;flex-shrink:0;}

/* ===== SIDEBAR ===== */
.app{display:flex;height:100%;position:relative;z-index:1;}
.sb{width:380px;min-width:380px;background:var(--bg2);border-right:1px solid var(--border);display:flex;flex-direction:column;transition:transform .3s;}
.sb-hd{padding:10px 14px;display:flex;align-items:center;justify-content:space-between;background:var(--bg3);}
.sb-user{display:flex;align-items:center;gap:10px;}
.sb-user img{width:40px;height:40px;border-radius:50%;object-fit:cover;border:2px solid var(--border);}
.sb-user .su-n{font-size:15px;font-weight:600;}
.sb-user .su-id{font-size:10.5px;color:var(--fg3);font-family:'Space Grotesk',sans-serif;}
.sb-btns{display:flex;gap:2px;}
.ib{width:34px;height:34px;border-radius:50%;border:none;background:transparent;color:var(--fg3);cursor:pointer;display:flex;align-items:center;justify-content:center;font-size:16px;transition:all .12s;}
.ib:hover{color:var(--fg);background:var(--bg4);}
.sb-srch{padding:8px 12px;position:relative;}
.sb-srch i{position:absolute;left:24px;top:50%;transform:translateY(-50%);color:var(--fg3);font-size:12px;}
.sb-srch input{width:100%;padding:7px 10px 7px 34px;border-radius:8px;border:none;background:var(--bg3);color:var(--fg);font-size:12px;outline:none;}
.sb-srch input::placeholder{color:var(--fg3);}
.cl{flex:1;overflow-y:auto;}
.ci{display:flex;align-items:center;gap:11px;padding:10px 14px;cursor:pointer;transition:background .1s;}
.ci:hover{background:var(--bg3);}
.ci.act{background:var(--accent-glow);}
.ci-aw{position:relative;flex-shrink:0;}
.ci-aw img{width:48px;height:48px;border-radius:50%;object-fit:cover;}
.ci-aw .od{width:10px;height:10px;border-radius:50%;border:2px solid var(--bg2);position:absolute;bottom:1px;right:1px;}
.ci-aw .od.on{background:var(--accent);}
.ci-aw .od.off{background:var(--fg3);}
.ci-if{flex:1;min-width:0;}
.ci-n{font-size:14px;font-weight:500;display:flex;align-items:center;gap:5px;}
.ci-n .gt{font-size:8px;background:var(--accent);color:#fff;padding:1px 4px;border-radius:3px;font-weight:700;}
.ci-p{font-size:12px;color:var(--fg3);white-space:nowrap;overflow:hidden;text-overflow:ellipsis;margin-top:1px;}
.ci-m{flex-shrink:0;text-align:right;}
.ci-t{font-size:10px;color:var(--fg3);}
.sb-ft{padding:8px 14px;background:var(--bg3);border-top:1px solid var(--border);display:flex;align-items:center;gap:10px;}
.sb-ft .bb{width:34px;height:34px;border-radius:50%;border:none;background:transparent;color:var(--fg3);cursor:pointer;display:flex;align-items:center;justify-content:center;font-size:17px;transition:color .12s;}
.sb-ft .bb:hover{color:var(--fg);}

/* ===== CHAT ===== */
.ca{flex:1;display:flex;flex-direction:column;background:var(--chat-bg);position:relative;}
.ca-empty{flex:1;display:flex;flex-direction:column;align-items:center;justify-content:center;color:var(--fg3);gap:8px;padding:40px;text-align:center;}
.ca-empty i{font-size:48px;color:var(--bg4);margin-bottom:4px;}
.ca-empty p{font-size:13px;max-width:280px;line-height:1.5;}
.ch{padding:10px 16px;display:flex;align-items:center;gap:11px;background:var(--topbar);border-bottom:1px solid var(--border);z-index:5;}
.ch img{width:40px;height:40px;border-radius:50%;object-fit:cover;}
.ch-if{flex:1;}
.ch-n{font-size:15px;font-weight:600;}
.ch-s{font-size:11px;color:var(--fg3);}
.ch-s .od{width:5px;height:5px;border-radius:50%;background:var(--accent);display:inline-block;margin-right:3px;}
.ch-ab{display:flex;gap:2px;}
.bk{display:none;width:34px;height:34px;border-radius:50%;border:none;background:transparent;color:var(--fg3);cursor:pointer;align-items:center;justify-content:center;font-size:16px;margin-right:4px;}
.bk:hover{color:var(--fg);}

.ms{flex:1;overflow-y:auto;padding:10px 16px;display:flex;flex-direction:column;gap:2px;}
.ds{text-align:center;padding:6px 0;font-size:10.5px;color:var(--fg3);}
.ds span{background:var(--bg3);padding:2px 10px;border-radius:6px;}
.mg{display:flex;flex-direction:column;max-width:65%;animation:mi .2s ease;}
.mg.s{align-self:flex-end;align-items:flex-end;}
.mg.r{align-self:flex-start;align-items:flex-start;}
@keyframes mi{from{opacity:0;transform:translateY(5px);}to{opacity:1;transform:translateY(0);}}
.mb{padding:6px 8px 4px;border-radius:7px;font-size:13.5px;line-height:1.42;word-wrap:break-word;max-width:100%;}
.s .mb{background:var(--sent);border-top-right-radius:0;}
.r .mb{background:var(--recv);border:1px solid var(--border);border-top-left-radius:0;}
.m-sn{font-size:11px;font-weight:600;margin-bottom:1px;}
.mt{font-size:9.5px;color:var(--fg3);margin-top:1px;padding:0 2px;display:flex;align-items:center;gap:3px;}
.mt .ck{color:var(--accent);font-size:10px;}
.mb img.pi{max-width:280px;max-height:220px;border-radius:5px;cursor:pointer;display:block;margin:1px 0;}
.vm{display:flex;align-items:center;gap:7px;min-width:170px;padding:3px 0;cursor:pointer;}
.vpb{width:30px;height:30px;border-radius:50%;background:none;border:1px solid var(--fg3);color:var(--fg);cursor:pointer;display:flex;align-items:center;justify-content:center;font-size:10px;flex-shrink:0;transition:all .12s;}
.vpb:hover{border-color:var(--accent);color:var(--accent);}
.vw{flex:1;display:flex;align-items:center;gap:2px;height:24px;}
.vb{width:3px;border-radius:1.5px;background:var(--fg3);transition:height .1s,background .1s;}
.vb.ac{background:var(--accent);}
.vd{font-size:10px;color:var(--fg3);font-variant-numeric:tabular-nums;}
.ti{display:none;align-self:flex-start;padding:8px 12px;background:var(--recv);border:1px solid var(--border);border-top-left-radius:0;gap:3px;align-items:center;}
.ti.show{display:flex;}
.td{width:5px;height:5px;border-radius:50%;background:var(--fg3);animation:tb 1.4s ease-in-out infinite;}
.td:nth-child(2){animation-delay:.2s;}
.td:nth-child(3){animation-delay:.4s;}
@keyframes tb{0%,60%,100%{transform:translateY(0);opacity:.3;}30%{transform:translateY(-4px);opacity:1;}}

.cb{padding:8px 10px;display:flex;align-items:flex-end;gap:5px;background:var(--topbar);border-top:1px solid var(--border);}
.cb .ib{font-size:18px;}
.mi-w{flex:1;background:var(--bg3);border-radius:8px;padding:1px;display:flex;align-items:flex-end;}
.mi{flex:1;background:transparent;border:none;color:var(--fg);font-size:13px;padding:8px 10px;outline:none;resize:none;max-height:100px;line-height:1.4;min-width:0;}
.mi::placeholder{color:var(--fg3);}
.sb-s{width:40px;height:40px;border-radius:50%;border:none;background:var(--accent);color:#fff;cursor:pointer;display:flex;align-items:center;justify-content:center;font-size:14px;flex-shrink:0;transition:all .12s;}
.sb-s:hover{background:var(--accent2);transform:scale(1.05);}

.rb{display:none;align-items:center;gap:8px;padding:6px 12px;background:var(--bg3);border-radius:8px;flex:1;}
.rb.show{display:flex;}
.rd{width:7px;height:7px;border-radius:50%;background:var(--red);animation:rp 1s infinite;}
@keyframes rp{0%,100%{opacity:1;}50%{opacity:.3;}}
.rt{font-size:12px;font-weight:600;color:var(--red);font-variant-numeric:tabular-nums;min-width:36px;}
.rw{flex:1;display:flex;align-items:center;gap:2px;height:20px;overflow:hidden;}
.rw .vb{background:var(--red);animation:ra .5s ease-in-out infinite alternate;}
.rw .vb:nth-child(odd){animation-direction:alternate-reverse;}
@keyframes ra{from{height:2px;}to{height:16px;}}
.rcb{width:30px;height:30px;border-radius:50%;border:none;cursor:pointer;display:flex;align-items:center;justify-content:center;font-size:11px;transition:transform .1s;flex-shrink:0;}
.rcb:hover{transform:scale(1.1);}
.rc-x{background:var(--bg);color:var(--fg3);}
.rc-s{background:var(--accent);color:#fff;}

.ip{display:none;align-items:center;gap:8px;padding:6px 10px;background:var(--bg3);border-radius:8px;margin-bottom:3px;}
.ip.show{display:flex;}
.ip img{width:44px;height:44px;border-radius:6px;object-fit:cover;flex-shrink:0;}
.ip .ip-i{flex:1;min-width:0;font-size:11px;color:var(--fg3);}
.ip .ip-n{color:var(--fg);font-weight:500;font-size:11.5px;}
.ip .ip-x{background:none;border:none;color:var(--red);cursor:pointer;font-size:11px;flex-shrink:0;}

/* ===== MODALS ===== */
.mo{position:fixed;inset:0;background:rgba(0,0,0,.7);z-index:100;display:none;align-items:center;justify-content:center;}
.mo.show{display:flex;}
.md{background:var(--bg2);border:1px solid var(--border);border-radius:14px;padding:26px;width:420px;max-width:92vw;position:relative;animation:mdi .2s ease;}
@keyframes mdi{from{opacity:0;transform:scale(.96);}to{opacity:1;transform:scale(1);}}
.mx{position:absolute;top:12px;right:12px;background:none;border:none;color:var(--fg3);cursor:pointer;font-size:16px;padding:4px;}
.mx:hover{color:var(--fg);}
.mt-t{font-family:'Space Grotesk',sans-serif;font-size:17px;font-weight:700;margin-bottom:3px;}
.mt-d{font-size:12px;color:var(--fg3);margin-bottom:18px;}
.md .fg{margin-bottom:12px;}
.md .fgi input{padding-left:12px;}
.md .lp-btn{margin-top:4px;}

/* Settings */
.ss{margin-bottom:18px;}
.ss-t{font-size:12px;color:var(--accent);font-weight:700;margin-bottom:8px;display:flex;align-items:center;gap:5px;}
.sr{display:flex;align-items:center;justify-content:space-between;padding:10px 12px;background:var(--bg3);border-radius:8px;margin-bottom:5px;}
.sr-i{flex:1;}
.sr-l{font-size:13px;font-weight:500;}
.sr-d{font-size:10.5px;color:var(--fg3);margin-top:1px;}
.tgl{position:relative;width:42px;height:22px;flex-shrink:0;}
.tgl input{opacity:0;width:0;height:0;position:absolute;}
.tgl .sl{position:absolute;inset:0;background:var(--fg3);border-radius:11px;cursor:pointer;transition:background .3s;}
.tgl .sl::before{content:'';position:absolute;width:16px;height:16px;border-radius:50%;background:#fff;top:3px;left:3px;transition:transform .3s;}
.tgl input:checked+.sl{background:var(--accent);}
.tgl input:checked+.sl::before{transform:translateX(20px);}
.au{display:flex;align-items:center;gap:12px;}
.au img{width:52px;height:52px;border-radius:50%;object-fit:cover;border:2px solid var(--border);}
.au-b{padding:7px 14px;border-radius:7px;border:1px solid var(--border);background:var(--bg3);color:var(--fg);font-size:11.5px;font-weight:600;cursor:pointer;transition:all .12s;}
.au-b:hover{border-color:var(--accent);color:var(--accent);}
.co{display:flex;gap:7px;flex-wrap:wrap;}
.co-d{width:34px;height:34px;border-radius:50%;border:3px solid transparent;cursor:pointer;transition:all .12s;display:flex;align-items:center;justify-content:center;}
.co-d:hover{transform:scale(1.1);}
.co-d.act{border-color:var(--fg);}
.co-d i{color:#fff;font-size:11px;display:none;}
.co-d.act i{display:block;}
.sib{background:var(--bg3);border-radius:8px;padding:10px 12px;}
.sib-r{display:flex;justify-content:space-between;padding:3px 0;font-size:12px;}
.sib-r .sl-l{color:var(--fg3);}
.sib-r .sl-v{font-weight:600;font-family:'Space Grotesk',sans-serif;}
.gml{max-height:160px;overflow-y:auto;}
.gm-i{display:flex;align-items:center;gap:8px;padding:7px 2px;border-bottom:1px solid var(--border);font-size:12.5px;}
.gm-i img{width:28px;height:28px;border-radius:50%;object-fit:cover;}
.gm-i input{accent-color:var(--accent);width:15px;height:15px;}

.lb{display:none;position:fixed;inset:0;background:rgba(0,0,0,.92);z-index:200;align-items:center;justify-content:center;cursor:pointer;}
.lb.show{display:flex;}
.lb img{max-width:92%;max-height:92%;border-radius:6px;object-fit:contain;}
.to{position:fixed;bottom:20px;left:50%;transform:translateX(-50%) translateY(70px);background:var(--bg3);border:1px solid var(--border);color:var(--fg);padding:9px 18px;border-radius:8px;font-size:12px;z-index:300;transition:transform .3s;display:flex;align-items:center;gap:6px;}
.to.show{transform:translateX(-50%) translateY(0);}
.to i{color:var(--accent);}

@media(max-width:768px){
.sb{position:fixed;left:0;top:0;bottom:0;z-index:50;width:100%;min-width:unset;transform:translateX(0);}
.sb.hid{transform:translateX(-100%);}
.bk{display:flex;}
.mg{max-width:88%;}
}
</style>
</head>
<body>

<div class="lb" id="lb" onclick="this.classList.remove('show')"><img id="lbI" src="" alt=""></div>
<div class="to" id="to"><i class="fas fa-check-circle"></i><span id="toM"></span></div>

<!-- LOGIN PAGE -->
<div class="page" id="loginPage">
  <div class="lp-glow"></div>
  <div class="lp-glow2"></div>
  <div class="lp-card">
    <div class="lp-head"><i class="fas fa-comment-dots"></i><span>faiz.com</span></div>
    <div class="lp-sub">Create your account to start chatting</div>
    <form id="regForm">
      <div class="fg">
        <label>Full Name</label>
        <div class="fgi"><input type="text" id="rN" placeholder="Your full name" required><i class="fas fa-user fi"></i></div>
        <div class="fe" id="eN"></div>
      </div>
      <div class="fg">
        <label>Phone Number</label>
        <div class="fgi"><input type="tel" id="rP" placeholder="+1 234 567 8900" required><i class="fas fa-phone fi"></i></div>
        <div class="fe" id="eP"></div>
      </div>
      <div class="fg">
        <label>Email</label>
        <div class="fgi"><input type="email" id="rE" placeholder="you@example.com" required><i class="fas fa-envelope fi"></i></div>
        <div class="fe" id="eE"></div>
      </div>
      <div class="fg">
        <label>Password</label>
        <div class="fgi">
          <input type="password" id="rW" placeholder="Create a password" required>
          <i class="fas fa-lock fi"></i>
          <button type="button" class="pwt" onclick="tp('rW',this)"><i class="fas fa-eye"></i></button>
        </div>
      </div>
      <div class="lp-hint"><i class="fas fa-shield-halved"></i><span><strong>Secret Code</strong> — Your private key for adding contacts, creating groups, and security settings.</span></div>
      <div class="fg">
        <label>My Secret Code</label>
        <div class="fgi">
          <input type="password" id="rS" placeholder="Enter your secret code" required>
          <i class="fas fa-key fi"></i>
          <button type="button" class="pwt" onclick="tp('rS',this)"><i class="fas fa-eye"></i></button>
        </div>
        <div class="fe" id="eS"></div>
      </div>
      <button type="submit" class="lp-btn"><i class="fas fa-arrow-right" style="margin-right:6px;font-size:12px;"></i>Register and Start Chatting</button>
    </form>
  </div>
</div>

<!-- MAIN APP -->
<div class="page off" id="appPage">
<div class="app">
  <aside class="sb" id="sb">
    <div class="sb-hd">
      <div class="sb-user">
        <img id="suA" src="" alt="">
        <div><div class="su-n" id="suN"></div><div class="su-id" id="suI"></div></div>
      </div>
      <div class="sb-btns">
        <button class="ib" onclick="oM('addM')"><i class="fas fa-user-plus"></i></button>
        <button class="ib" onclick="oM('grpM')"><i class="fas fa-users"></i></button>
        <button class="ib" onclick="oM('setM')"><i class="fas fa-gear"></i></button>
      </div>
    </div>
    <div class="sb-srch"><i class="fas fa-search"></i><input type="text" placeholder="Search or start new chat" id="sI" oninput="rCL()"></div>
    <div class="cl" id="cL"></div>
    <div class="sb-ft">
      <button class="bb" onclick="oM('setM')"><i class="fas fa-gear"></i></button>
      <button class="bb" onclick="doLogout()"><i class="fas fa-right-from-bracket"></i></button>
    </div>
  </aside>
  <main class="ca" id="ca">
    <div class="ca-empty" id="emC"><i class="fas fa-comment-dots"></i><p>Send and receive messages. Tap a contact to start chatting.</p></div>
    <div class="ch" id="chT" style="display:none;">
      <button class="bk" onclick="gB()"><i class="fas fa-arrow-left"></i></button>
      <img id="chA" src="" alt="">
      <div class="ch-if"><div class="ch-n" id="chN"></div><div class="ch-s" id="chS"></div></div>
      <div class="ch-ab">
        <button class="ib" onclick="tst('Calling...')"><i class="fas fa-video"></i></button>
        <button class="ib" onclick="dC()"><i class="fas fa-trash-can"></i></button>
      </div>
    </div>
    <div class="ms" id="msC" style="display:none;"></div>
    <div class="cb" id="cbT" style="display:none;">
      <div class="ip" id="ipB">
        <img id="ipI" src="" alt="">
        <div class="ip-i"><div class="ip-n" id="ipN"></div><div>Ready</div></div>
        <button class="ip-x" onclick="rIP()"><i class="fas fa-xmark"></i></button>
      </div>
      <div class="rb" id="rB">
        <div class="rd"></div>
        <div class="rt" id="rT">0:00</div>
        <div class="rw" id="rW"></div>
        <button class="rcb rc-x" onclick="cR()"><i class="fas fa-xmark"></i></button>
        <button class="rcb rc-s" onclick="sR()"><i class="fas fa-paper-plane"></i></button>
      </div>
      <div id="iR" style="display:flex;align-items:flex-end;gap:5px;flex:1;">
        <button class="ib" onclick="iE()"><i class="fas fa-face-smile"></i></button>
        <button class="ib" onclick="document.getElementById('fI').click()"><i class="fas fa-paperclip"></i></button>
        <input type="file" id="fI" accept="image/*" style="display:none" onchange="hF(event)">
        <div class="mi-w"><textarea class="mi" id="mI" rows="1" placeholder="Type a message" onkeydown="hKD(event)" oninput="aR(this)"></textarea></div>
        <button class="ib" id="micB" onmousedown="sRC()" onmouseup="eRC()" ontouchstart="sRC()" ontouchend="eRC()"><i class="fas fa-microphone"></i></button>
        <button class="sb-s" onclick="sM()"><i class="fas fa-paper-plane"></i></button>
      </div>
    </div>
  </main>
</div>
</div>

<!-- ADD CONTACT -->
<div class="mo" id="addM">
  <div class="md">
    <button class="mx" onclick="cM('addM')"><i class="fas fa-xmark"></i></button>
    <div class="mt-t">Add Contact</div>
    <div class="mt-d">Add someone by phone number</div>
    <form onsubmit="aC(event)">
      <div class="fg"><label>Name</label><div class="fgi"><input type="text" id="aCN" placeholder="Contact name" required><i class="fas fa-user fi"></i></div></div>
      <div class="fg"><label>Phone</label><div class="fgi"><input type="tel" id="aCP" placeholder="+1 234 567 8900" required><i class="fas fa-phone fi"></i></div><div class="fe" id="aCE"></div></div>
      <div class="lp-hint" style="margin-top:2px;"><i class="fas fa-shield-halved"></i><span>Verify with your <strong>secret code</strong></span></div>
      <div class="fg"><label>Secret Code</label><div class="fgi"><input type="password" id="aCS" placeholder="Your secret code" required><i class="fas fa-key fi"></i></div><div class="fe" id="aCSE"></div></div>
      <button type="submit" class="lp-btn">Add Contact</button>
    </form>
  </div>
</div>

<!-- CREATE GROUP -->
<div class="mo" id="grpM">
  <div class="md">
    <button class="mx" onclick="cM('grpM')"><i class="fas fa-xmark"></i></button>
    <div class="mt-t">Create Group</div>
    <div class="mt-d">Start a group conversation</div>
    <form onsubmit="cG(event)">
      <div class="fg"><label>Group Name</label><div class="fgi"><input type="text" id="gCN" placeholder="e.g. Family" required><i class="fas fa-users fi"></i></div></div>
      <div class="fg"><label>Members</label><div id="gCM" class="gml"></div></div>
      <div class="lp-hint" style="margin-top:2px;"><i class="fas fa-shield-halved"></i><span>Verify with your <strong>secret code</strong></span></div>
      <div class="fg"><label>Secret Code</label><div class="fgi"><input type="password" id="gCS" placeholder="Your secret code" required><i class="fas fa-key fi"></i></div><div class="fe" id="gCSE"></div></div>
      <button type="submit" class="lp-btn">Create Group</button>
    </form>
  </div>
</div>

<!-- SETTINGS -->
<div class="mo" id="setM">
  <div class="md" style="width:430px;">
    <button class="mx" onclick="cM('setM')"><i class="fas fa-xmark"></i></button>
    <div class="mt-t">Settings</div>
    <div class="mt-d">Customize your account</div>
    <div class="ss">
      <div class="ss-t"><i class="fas fa-user-circle"></i> Profile</div>
      <div class="au">
        <img id="sA" src="" alt="">
        <div>
          <button class="au-b" onclick="document.getElementById('aF').click()"><i class="fas fa-camera" style="margin-right:4px;"></i>Change Photo</button>
          <input type="file" id="aF" accept="image/*" style="display:none" onchange="uA(event)">
          <div style="font-size:10px;color:var(--fg3);margin-top:3px;">JPG, PNG max 5MB</div>
        </div>
      </div>
      <div class="sib" style="margin-top:10px;">
        <div class="sib-r"><span class="sl-l">Name</span><span class="sl-v" id="sN"></span></div>
        <div class="sib-r"><span class="sl-l">Phone</span><span class="sl-v" id="sP"></span></div>
        <div class="sib-r"><span class="sl-l">Email</span><span class="sl-v" id="sE2"></span></div>
        <div class="sib-r"><span class="sl-l">ID</span><span class="sl-v" id="sI2" style="color:var(--accent);"></span></div>
      </div>
    </div>
    <div class="ss">
      <div class="ss-t"><i class="fas fa-palette"></i> Theme Color</div>
      <div class="co" id="coO">
        <div class="co-d" data-c="black" style="background:#222;border:1px solid #444;" onclick="sTC('black')"><i class="fas fa-check"></i></div>
        <div class="co-d" data-c="green" style="background:#00a884;" onclick="sTC('green')"><i class="fas fa-check"></i></div>
        <div class="co-d" data-c="blue" style="background:#0084ff;" onclick="sTC('blue')"><i class="fas fa-check"></i></div>
        <div class="co-d" data-c="red" style="background:#ea0038;" onclick="sTC('red')"><i class="fas fa-check"></i></div>
        <div class="co-d" data-c="white" style="background:#cccccc;" onclick="sTC('white')"><i class="fas fa-check" style="color:#333;"></i></div>
      </div>
    </div>
    <div class="ss">
      <div class="ss-t"><i class="fas fa-shield-halved"></i> Security</div>
      <div class="sr">
        <div class="sr-i"><div class="sr-l">Change Secret Code</div><div class="sr-d">Update your verification code</div></div>
        <button class="au-b" style="padding:5px 10px;font-size:10.5px;" onclick="oM('csM')">Change</button>
      </div>
    </div>
    <div class="ss">
      <div class="ss-t"><i class="fas fa-right-from-bracket"></i> Account</div>
      <button class="lp-btn" style="background:var(--red);" onclick="doLogout()">Logout</button>
    </div>
  </div>
</div>

<!-- CHANGE SECRET -->
<div class="mo" id="csM">
  <div class="md" style="width:350px;">
    <button class="mx" onclick="cM('csM')"><i class="fas fa-xmark"></i></button>
    <div class="mt-t">Change Secret Code</div>
    <div class="mt-d">Enter current code, then set new one</div>
    <form onsubmit="cSC(event)">
      <div class="fg"><label>Current Code</label><div class="fgi"><input type="password" id="csO" placeholder="Current code" required><i class="fas fa-key fi"></i></div><div class="fe" id="csOE"></div></div>
      <div class="fg"><label>New Code</label><div class="fgi"><input type="password" id="csN" placeholder="New code" required minlength="3"><i class="fas fa-key fi"></i></div></div>
      <div class="fg"><label>Confirm New Code</label><div class="fgi"><input type="password" id="csC" placeholder="Confirm" required><i class="fas fa-key fi"></i></div><div class="fe" id="csCE"></div></div>
      <button type="submit" class="lp-btn">Update</button>
    </form>
  </div>
</div>

<script>
// ===== THEME COLORS =====
const TC={
  black:{a:'#555555',a2:'#6a6a6a',g:'rgba(85,85,85,.05)',b:'#1a1a1a',b2:'#222222',s:'#1a1a1a',tb:'rgba(8,8,8,.96)'},
  green:{a:'#00a884',a2:'#00c49a',g:'rgba(0,168,132,.06)',b:'#1a1a1a',b2:'#222222',s:'#005c4b',tb:'rgba(10,10,10,.95)'},
  blue:{a:'#0084ff',a2:'#339dff',g:'rgba(0,132,255,.06)',b:'#151d28',b2:'#1a2535',s:'#003d7a',tb:'rgba(8,10,14,.95)'},
  red:{a:'#ea0038',a2:'#ff1a4a',g:'rgba(234,0,56,.06)',b:'#1f1418',b2:'#2a1a1f',s:'#5c0020',tb:'rgba(12,8,9,.95)'},
  white:{a:'#aaaaaa',a2:'#cccccc',g:'rgba(170,170,170,.05)',b:'#1a1a1a',b2:'#222222',s:'#222222',tb:'rgba(10,10,10,.95)'}
};
let curTC='black';

function sTC(c){
  curTC=c;const v=TC[c],r=document.documentElement.style;
  r.setProperty('--accent',v.a);r.setProperty('--accent2',v.a2);
  r.setProperty('--accent-glow',v.g);r.setProperty('--border',v.b);
  r.setProperty('--border2',v.b2);r.setProperty('--sent',v.s);
  r.setProperty('--topbar',v.tb);
  document.querySelectorAll('.co-d').forEach(e=>e.classList.toggle('act',e.dataset.c===c));
  if(U)localStorage.setItem('fc_'+U.id,c);
}

// ===== STATE =====
let U=null,CN=[],GR=[],aId=null,pImg=null,mR=null,aC=[],rIv=null,rS=0,iR=false,cA=null;

// ===== STORAGE =====
function gS(k){try{return JSON.parse(localStorage.getItem(k))}catch{return null}}
function sS(k,v){localStorage.setItem(k,JSON.stringify(v))}
function sv(){if(!U)return;sS('fu',U);sS('fc_'+U.id,CN);sS('fg_'+U.id,GR)}
function ld(){if(!U)return;CN=gS('fc_'+U.id)||[];GR=gS('fg_'+U.id)||[];curTC=gS('ftc_'+U.id)||'black'}
async function hp(p){const d=new TextEncoder().encode(p+'_fx');const h=await crypto.subtle.digest('SHA-256',d);return Array.from(new Uint8Array(h)).map(b=>b.toString(16).padStart(2,'0')).join('')}

// ===== AUTH =====
function hE(){}// no-op helper
function sE(id,m){const e=document.getElementById(id);e.textContent=m;e.classList.add('show')}
function cE(){document.querySelectorAll('.fe').forEach(e=>{e.textContent='';e.classList.remove('show')})}
function tp(id,btn){const i=document.getElementById(id),ic=btn.querySelector('i');if(i.type==='password'){i.type='text';ic.className='fas fa-eye-slash'}else{i.type='password';ic.className='fas fa-eye'}}

document.getElementById('regForm').addEventListener('submit',async function(e){
  e.preventDefault();cE();
  const nm=document.getElementById('rN').value.trim();
  const ph=document.getElementById('rP').value.trim();
  const em=document.getElementById('rE').value.trim().toLowerCase();
  const sc=document.getElementById('rS').value;
  let ok=true;
  if(nm.length<2){sE('eN','Name too short');ok=false}
  if(!/^[\d\s\+\-\(\)]{7,15}$/.test(ph)){sE('eP','Invalid phone number');ok=false}
  if(!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(em)){sE('eE','Invalid email');ok=false}
  if(sc.length<3){sE('eS','Code must be at least 3 characters');ok=false}
  if(!ok)return;

  const all=gS('fall')||[];
  if(all.find(u=>u.em===em)){sE('eE','Email already registered');return}

  const id='FA'+Date.now().toString(36).toUpperCase()+Math.random().toString(36).slice(2,5).toUpperCase();
  const sh=await hp(sc);
  const av='https://picsum.photos/seed/'+encodeURIComponent(id)+'/200/200.jpg';

  U={id,nm,ph,em,sh,av};
  all.push({id,em,sh});sS('fall',all);
  sv();ld();
  enterApp();
});

function doLogout(){
  U=null;CN=[];GR=[];aId=null;
  document.getElementById('regForm').reset();
  document.getElementById('loginPage').classList.remove('off');
  document.getElementById('appPage').classList.add('off');
  cM('setM');
}

// ===== ENTER APP =====
function enterApp(){
  document.getElementById('loginPage').classList.add('off');
  document.getElementById('appPage').classList.remove('off');
  document.getElementById('suA').src=U.av;
  document.getElementById('suN').textContent=U.nm;
  document.getElementById('suI').textContent=U.id;
  sTC(curTC);
  aId=null;rCL();shEm();
}

// ===== CONTACTS LIST =====
function bL(){
  const l=[];
  CN.forEach(c=>l.push({...c,ig:false}));
  GR.forEach(g=>l.push({id:g.id,nm:g.nm,ph:g.mids.length+' members',av:g.av,on:true,ig:true,mids:g.mids}));
  return l;
}
function rCL(){
  const el=document.getElementById('cL');el.innerHTML='';
  const q=(document.getElementById('sI').value||'').toLowerCase();
  bL().filter(c=>c.nm.toLowerCase().includes(q)||c.ph.includes(q)).forEach(c=>{
    const ms=gM(c.id),la=ms[ms.length-1];
    let pv=c.ig?'Group created':'No messages yet';
    if(la){
      if(la.t==='photo')pv='<i class="fas fa-image" style="color:var(--accent);font-size:9px;"></i> Photo';
      else if(la.t==='voice')pv='<i class="fas fa-microphone" style="color:var(--accent);font-size:9px;"></i> Voice';
      else pv=esc(la.tx).substring(0,36);
    }
    const d=document.createElement('div');
    d.className='ci'+(c.id===aId?' act':'');
    d.onclick=()=>oC(c.id);
    d.innerHTML=`<div class="ci-aw"><img src="${c.av}" alt=""><div class="od ${c.on?'on':'off'}"></div></div><div class="ci-if"><div class="ci-n">${esc(c.nm)}${c.ig?' <span class="gt">GROUP</span>':''}</div><div class="ci-p">${pv}</div></div><div class="ci-m"><div class="ci-t">${la?la.tm:''}</div></div>`;
    el.appendChild(d);
  });
}

// ===== CHAT =====
function shEm(){document.getElementById('emC').style.display='flex';document.getElementById('chT').style.display='none';document.getElementById('msC').style.display='none';document.getElementById('cbT').style.display='none'}
function oC(id){
  aId=id;const c=bL().find(x=>x.id===id);if(!c)return;
  document.getElementById('emC').style.display='none';
  document.getElementById('chT').style.display='flex';
  document.getElementById('msC').style.display='flex';
  document.getElementById('cbT').style.display='flex';
  document.getElementById('chA').src=c.av;
  document.getElementById('chN').textContent=c.nm;
  document.getElementById('chS').innerHTML=c.ig?'<i class="fas fa-users" style="font-size:9px;margin-right:2px;"></i>'+c.ph:(c.on?'<span class="od"></span>online':'last seen recently');
  rM(c);rCL();document.getElementById('sb').classList.add('hid');
}
function rM(c){
  const ct=document.getElementById('msC');ct.innerHTML='';
  const ms=gM(c.id);
  if(!ms.length){ct.innerHTML='<div style="text-align:center;padding:40px 0;color:var(--fg3);font-size:12px;"><i class="fas fa-lock" style="font-size:13px;display:block;margin-bottom:5px;"></i>Messages are end-to-end encrypted</div>'}
  else{ms.forEach((m,i)=>{
    const g=document.createElement('div');g.className='mg '+(m.s?'s':'r');
    g.style.animationDelay=Math.min(i*.012,.1)+'s';
    let bub='';
    if(m.t==='text'){let sl='';if(!m.s&&c.ig&&m.sn){const sc=CN.find(x=>x.id===m.si);sl=`<div class="m-sn" style="color:${sc?sc.cl||'var(--accent)':'var(--accent)'}">${esc(m.sn)}</div>`}bub=sl+esc(m.tx)}
    else if(m.t==='photo')bub=`<img class="pi" src="${m.sr}" alt="" onclick="document.getElementById('lbI').src='${m.sr}';document.getElementById('lb').classList.add('show')" loading="lazy">`;
    else if(m.t==='voice'){const bars=m.bars.map(h=>`<div class="vb" style="height:${h}px"></div>`).join('');bub=`<div class="vm" onclick="pV(this,'${c.id}',${i})"><button class="vpb"><i class="fas fa-play"></i></button><div class="vw">${bars}</div><div class="vd">${m.du}</div></div>`}
    g.innerHTML=`<div class="mb">${bub}</div><div class="mt">${m.tm}${m.s?' <i class="fas fa-check-double ck"></i>':''}</div>`;
    ct.appendChild(g);
  })}
  const ti=document.createElement('div');ti.className='ti';ti.id='tI';
  ti.innerHTML='<div class="td"></div><div class="td"></div><div class="td"></div>';
  ct.appendChild(ti);
  requestAnimationFrame(()=>{ct.scrollTop=ct.scrollHeight});
}
function dC(){if(!aId)return;sS('fm_'+U.id+'_'+aId,[]);rM(bL().find(x=>x.id===aId));rCL();tst('Chat deleted')}

// ===== MESSAGES =====
function gM(id){return gS('fm_'+U.id+'_'+id)||[]}
function sMV(id,m){sS('fm_'+U.id+'_'+id,m)}

// ===== SEND =====
function sM(){
  if(pImg){sI2();return}
  const inp=document.getElementById('mI'),tx=inp.value.trim();
  if(!tx||!aId)return;
  const ms=gM(aId);ms.push({t:'text',tx,tm:fT(),s:true});sMV(aId,ms);
  inp.value='';inp.style.height='auto';
  const c=bL().find(x=>x.id===aId);rM(c);rCL();sR2(c);
}
function hKD(e){if(e.key==='Enter'&&!e.shiftKey){e.preventDefault();sM()}}
function aR(el){el.style.height='auto';el.style.height=Math.min(el.scrollHeight,100)+'px'}

// ===== PHOTOS =====
function hF(e){
  const f=e.target.files[0];if(!f)return;
  if(!f.type.startsWith('image/')){tst('Select an image');return}
  if(f.size>10*1024*1024){tst('Max 10MB');return}
  const r=new FileReader();
  r.onload=ev=>{pImg={sr:ev.target.result,nm:f.name};document.getElementById('ipI').src=ev.target.result;document.getElementById('ipN').textContent=f.name;document.getElementById('ipB').classList.add('show')};
  r.readAsDataURL(f);e.target.value='';
}
function rIP(){pImg=null;document.getElementById('ipB').classList.remove('show')}
function sI2(){
  if(!pImg||!aId)return;
  const ms=gM(aId);ms.push({t:'photo',sr:pImg.sr,tm:fT(),s:true});sMV(aId,ms);rIP();
  const c=bL().find(x=>x.id===aId);rM(c);rCL();tst('Photo sent');sR2(c);
}

// ===== VOICE =====
async function sRC(){
  if(iR)return;
  try{
    const st=await navigator.mediaDevices.getUserMedia({audio:true});
    mR=new MediaRecorder(st);aC=[];
    mR.ondataavailable=e=>{if(e.data.size>0)aC.push(e.data)};
    mR.onstop=()=>{st.getTracks().forEach(t=>t.stop())};
    mR.start();iR=true;rS=0;
    document.getElementById('rB').classList.add('show');
    document.getElementById('iR').style.display='none';
    document.getElementById('ipB').classList.remove('show');
    rIv=setInterval(()=>{rS++;document.getElementById('rT').textContent=Math.floor(rS/60)+':'+String(rS%60).padStart(2,'0')},1000);
  }catch{tst('Microphone denied')}
}
function eRC(){}
function cR(){
  if(mR&&mR.state!=='inactive')mR.stop();
  iR=false;clearInterval(rIv);aC=[];
  document.getElementById('rB').classList.remove('show');
  document.getElementById('iR').style.display='flex';
}
function sR(){
  if(mR&&mR.state!=='inactive')mR.stop();
  iR=false;clearInterval(rIv);
  const du=Math.floor(rS/60)+':'+String(rS%60).padStart(2,'0');
  const bars=Array.from({length:16},()=>4+Math.floor(Math.random()*18));
  if(!aId){document.getElementById('rB').classList.remove('show');document.getElementById('iR').style.display='flex';return}
  let au=null;
  if(aC.length)au=URL.createObjectURL(new Blob(aC,{type:'audio/webm'}));
  const ms=gM(aId);ms.push({t:'voice',du,bars,tm:fT(),s:true,au});sMV(aId,ms);aC=[];
  document.getElementById('rB').classList.remove('show');
  document.getElementById('iR').style.display='flex';
  const c=bL().find(x=>x.id===aId);rM(c);rCL();tst('Voice sent');sR2(c);
}

// ===== PLAYBACK =====
function pV(el,cid,idx){
  const ms=gM(cid),m=ms[idx];
  const btn=el.querySelector('.vpb'),bars=el.querySelectorAll('.vb'),dur=el.querySelector('.vd');
  if(cA){cA.pause();cA=null;document.querySelectorAll('.vpb i').forEach(i=>i.className='fas fa-play');document.querySelectorAll('.vb').forEach(b=>b.classList.remove('ac'))}
  btn.innerHTML='<i class="fas fa-pause"></i>';
  if(m.au){
    const a=new Audio(m.au);cA=a;a.play();bars.forEach(b=>b.classList.add('ac'));
    a.ontimeupdate=()=>{const p=a.currentTime/a.duration;bars.forEach((b,i)=>b.classList.toggle('ac',i<=Math.floor(p*bars.length)));const r=Math.max(0,a.duration-a.currentTime);dur.textContent=Math.floor(r/60)+':'+String(Math.floor(r%60)).padStart(2,'0')};
    a.onended=()=>{btn.innerHTML='<i class="fas fa-play"></i>';bars.forEach(b=>b.classList.remove('ac'));dur.textContent=m.du;cA=null};
  }else{
    const tot=pD(m.du);let el2=0;
    const iv=setInterval(()=>{el2+=100;const p=el2/(tot*1000);bars.forEach((b,i)=>b.classList.toggle('ac',i<=Math.floor(p*bars.length)));const r=Math.max(0,tot-el2/1000);dur.textContent=Math.floor(r/60)+':'+String(Math.floor(r%60)).padStart(2,'0');if(p>=1){clearInterval(iv);btn.innerHTML='<i class="fas fa-play"></i>';bars.forEach(b=>b.classList.remove('ac'));dur.textContent=m.du}},100);
  }
}
function pD(s){const p=s.split(':');return parseInt(p[0])*60+parseInt(p[1])}

// ===== AUTO REPLY =====
function sR2(c){
  setTimeout(()=>{const t=document.getElementById('tI');if(t&&aId===c.id){t.classList.add('show');document.getElementById('msC').scrollTop=99999}},400);
  const rs=['Got it!','Sure.','Okay!','Sounds good.','Haha','I see.','Let me check.','Noted.','Thanks!','Right.','Will do.','Nice!','Perfect.','No problem.','Absolutely.','Great.'];
  setTimeout(()=>{
    const t=document.getElementById('tI');if(t)t.classList.remove('show');
    if(aId!==c.id)return;
    const ms=gM(c.id);
    const reply={t:'text',tx:rs[Math.floor(Math.random()*rs.length)],tm:fT(),s:false};
    if(c.ig&&c.mids){const mc=CN.filter(x=>c.mids.includes(x.id));if(mc.length){const pk=mc[Math.floor(Math.random()*mc.length)];reply.si=pk.id;reply.sn=pk.nm}}
    ms.push(reply);sMV(c.id,ms);rM(c);rCL();
  },1000+Math.random()*2000);
}

// ===== ADD CONTACT =====
async function aC2(e){
  e.preventDefault();cE();
  const nm=document.getElementById('aCN').value.trim();
  const ph=document.getElementById('aCP').value.trim();
  const sc=document.getElementById('aCS').value;
  if(nm.length<2){sE('aCE','Invalid name');return}
  if(!/^[\d\s\+\-\(\)]{7,15}$/.test(ph)){sE('aCE','Invalid phone');return}
  if(CN.find(c=>c.ph===ph)){sE('aCE','Number exists');return}
  const h=await hp(sc);
  if(h!==U.sh){sE('aCSE','Wrong secret code');return}
  const cls=['#0084ff','#ea0038','#ff6b00','#9b59b6','#e91e63','#00bcd4','#ff9800','#8bc34a'];
  CN.push({id:'C'+Date.now().toString(36).toUpperCase(),nm,ph,av:'https://picsum.photos/seed/'+encodeURIComponent(ph)+'/200/200.jpg',on:Math.random()>.3,cl:cls[Math.floor(Math.random()*cls.length)]});
  sv();cM('addM');
  document.getElementById('aCN').value='';document.getElementById('aCP').value='';document.getElementById('aCS').value='';
  rCL();tst(nm+' added');
}
// Fix: bind the form
document.querySelector('#addM form').onsubmit=aC2;

// ===== CREATE GROUP =====
async function cG2(e){
  e.preventDefault();cE();
  const nm=document.getElementById('gCN').value.trim();
  const sc=document.getElementById('gCS').value;
  if(!nm){tst('Enter group name');return}
  const h=await hp(sc);
  if(h!==U.sh){sE('gCSE','Wrong secret code');return}
  const cks=document.querySelectorAll('#gCM input:checked');
  if(!cks.length){tst('Select members');return}
  const mids=Array.from(cks).map(c=>c.value);
  GR.push({id:'G'+Date.now().toString(36).toUpperCase(),nm,mids,av:'https://picsum.photos/seed/'+encodeURIComponent(nm+Date.now())+'/200/200.jpg'});
  sv();cM('grpM');
  document.getElementById('gCN').value='';document.getElementById('gCS').value='';
  rCL();tst('Group "'+nm+'" created');
}
document.querySelector('#grpM form').onsubmit=cG2;

function rGM(){
  const el=document.getElementById('gCM');el.innerHTML='';
  if(!CN.length){el.innerHTML='<div style="text-align:center;padding:14px;color:var(--fg3);font-size:11.5px;">No contacts yet</div>';return}
  CN.forEach(c=>{
    const d=document.createElement('label');d.className='gm-i';
    d.innerHTML=`<input type="checkbox" value="${c.id}"><img src="${c.av}" alt=""><span style="flex:1;">${esc(c.nm)}</span><span style="color:var(--fg3);font-size:10.5px;">${esc(c.ph)}</span>`;
    el.appendChild(d);
  });
}

// ===== CHANGE SECRET =====
async function cSC(e){
  e.preventDefault();cE();
  const old=document.getElementById('csO').value;
  const nw=document.getElementById('csN').value;
  const cf=document.getElementById('csC').value;
  const h=await hp(old);
  if(h!==U.sh){sE('csOE','Wrong current code');return}
  if(nw.length<3){tst('Too short');return}
  if(nw!==cf){sE('csCE','Codes do not match');return}
  U.sh=await hp(nw);
  const all=gS('fall')||[];const u=all.find(x=>x.id===U.id);
  if(u)u.sh=U.sh;sS('fall',all);
  sv();cM('csM');
  document.getElementById('csO').value='';document.getElementById('csN').value='';document.getElementById('csC').value='';
  tst('Secret code updated');
}
document.querySelector('#csM form').onsubmit=cSC;

// ===== AVATAR =====
function uA(e){
  const f=e.target.files[0];if(!f)return;
  if(!f.type.startsWith('image/')){tst('Select an image');return}
  if(f.size>5*1024*1024){tst('Max 5MB');return}
  const r=new FileReader();
  r.onload=ev=>{U.av=ev.target.result;sv();document.getElementById('sA').src=U.av;document.getElementById('suA').src=U.av;tst('Photo updated')};
  r.readAsDataURL(f);e.target.value='';
}

// ===== MODALS =====
function oM(id){
  document.getElementById(id).classList.add('show');cE();
  if(id==='setM'){
    document.getElementById('sA').src=U.av;
    document.getElementById('sN').textContent=U.nm;
    document.getElementById('sP').textContent=U.ph;
    document.getElementById('sE2').textContent=U.em;
    document.getElementById('sI2').textContent=U.id;
    sTC(curTC);
  }
  if(id==='grpM')rGM();
}
function cM(id){document.getElementById(id).classList.remove('show');cE()}

// ===== UTILS =====
function fT(){return new Date().toLocaleTimeString('en-US',{hour:'numeric',minute:'2-digit',hour12:true})}
function esc(s){const d=document.createElement('div');d.textContent=s;return d.innerHTML}
function tst(m){const t=document.getElementById('to');document.getElementById('toM').textContent=m;t.classList.add('show');setTimeout(()=>t.classList.remove('show'),2500)}
function gB(){document.getElementById('sb').classList.remove('hid')}
function iE(){
  const em=['😊','😂','❤️','🔥','👍','🎉','💯','✨','🙏','💪','😎','🤔','😅','🥳','👏','🎯'];
  const inp=document.getElementById('mI');const e=em[Math.floor(Math.random()*em.length)];
  const s=inp.selectionStart;inp.value=inp.value.substring(0,s)+e+inp.value.substring(inp.selectionEnd);inp.selectionStart=inp.selectionEnd=s+e.length;inp.focus();
}

// ===== INIT REC WAVE =====
(function(){const w=document.getElementById('rW');for(let i=0;i<26;i++){const b=document.createElement('div');b.className='vb';b.style.height=(2+Math.random()*14)+'px';b.style.animationDelay=(Math.random()*.5)+'s';w.appendChild(b)}})();

// ===== AUTO LOGIN =====
(function(){
  const saved=gS('fu');
  if(saved){U=saved;ld();enterApp()}
})();
</script>
</body>
</html>
