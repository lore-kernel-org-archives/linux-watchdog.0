Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375617;
	b=pDuRLO+HlGjBGqBfkEkASrJeYf9z2DNMwe8HqkLFpzhcOEXsggq/7JFdTYNMEeRFs1Ox
	 GnjkkJi0INcqaViac52URwTw/6h9ro5gxkNZ+4e4ZfEQC3ByOTq+X4MDR1sNp0Q5+CIiX
	 Gw/2DgO6V8TcbcWR6z2XuDuUPXAddYZXE8IeJIErnf2g7Zj1OP4jjN+GipO7mLc1sN7D3
	 GR5wZ3E9Lp4r9v17BpRXfo7xMLvbxuvMpddXW5fwSDN7oyep14YWwYZpUxQcs1PNAXLm1
	 Gwz4L1SRESqqa/mVLkWm9l7afqDIcF7EBR0w1FjXzRtoF+3AG9rVUaZ7CXSankCX/yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375617;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=0R5Gggk7lXxG4F6MRnE7JOMeA/I/Tr4O+9WGrqtqFwY=;
	b=HNSL3QnCxIqlpchI5n2szfdCOT6HfCU/TygJg8A4tHQAMCwVEF/MK2LgrvpgA+uClHXy
	 3bSrP2ssiSQDxDBvwT5fiADwORDQF3tgxbchlCJEbrp2gLIjXmI1Cef3v9wW0NbaLdG44
	 nYLmPVR2ejtUX1dr221dI/yGHMaX5kbq5hkeePNbAXU9eb5GSgxhZRF6Z0OU0wcVgW1SD
	 1NHXw/Za65VM+oe0uxm9ppzMHpRon55QorVcPJ7PFMfYiCQZ0rZrn/gzsCA9BSSw4+b6E
	 aJCq611h7t/H2K6r/KJWLVmVYY3lMtI9/h2/2yUU5ZwXSrSCGvGPrB81Y/iXNEVpf5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b="Eyjnj/XK";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EEQCsAwy;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E957606A32F
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 09:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E957606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=Eyjnj/XK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EEQCsAwy
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 74EDF1380224
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 04:13:36 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 04:13:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796375613;
	 x=1796379213; bh=0R5Gggk7lXxG4F6MRnE7JOMeA/I/Tr4O+9WGrqtqFwY=; b=
	Eyjnj/XKMGgAF4Xfsmni7EUg9feH/QDSj9BMyU7rrclz6XYvNecSypjW/arRv8A+
	FsMOv7LN/XmbZQWRNlGLPUnlrUIMV1+qZe5uEOHY5SeaVLEXomI5b5ulTVbQMqsu
	NH5+xKAIzhxZaEYh3MYYFU7uysq/CwktCTj02K62w0zeHCuXdajEJhjcWNkkYK8t
	XSoxVvzfkhIWyTTEPbTUpLzwzi/BfdJk3F6LlZRkSC1ehEjlMPs4vSL696pbFEa+
	DTxbw9LbYvuUUpvVZxZMKMO4e+150TsbpfCdcBXuMnSb+a6HAQItLG2363PSVirJ
	nN9V3dKkADfXDmsVORkfUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796375613; x=
	1796379213; bh=0R5Gggk7lXxG4F6MRnE7JOMeA/I/Tr4O+9WGrqtqFwY=; b=E
	EQCsAwy8DMQagAoN6+octjhgQECNClSzpko1XG1G4IzI5X45d/gQjoq3P3CJWDDu
	IrQmsXu0Sy1hVdP63FWE8VaThtmJN9IZjv9YR1g0yht+eHNQGUfoIWZz3rbIodQq
	FmMRetcTadkJYH2rKQa6BHWkBymiKlw6bglrrefjpEooztFF3FDrwJefRI3sOUjo
	JCw68PTmQysA/ShYbvIbmbbQnugNKd5yx3/j+8fX2nWRsuUWVZoX1+AqPLcWjJBR
	Ka+VRz0jZsMUDBalzSq6GJg3BB7ZS/OymVWvNUR9RRdb6Az+6MsHMFhYjfJiAcQs
	9bws/hSgscqd8ChBkR2Tw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796375613; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXdhdGNoZG9nQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:e308VztmkPTEW0x5GWL1JF2GiLimFfQPbQiWcSunWZ34j93
	qVi+1JBrWPGsAVmbZj11RgyA+k4Gtf/pC1eCUFyvDy6b41niG9jnyhU0nQfaWIT9
	lmT4PAINMCdKCXP+CHCvnOG5JOjsVxYVBOAVOtoiEdY2m2eNVVAnT701+GT3bpQ+
	kcJfBKAZlPEkW81DT0GbW11625mOOqxNl8rpkPCZoldWfpOSVHO+e0ynt07FvT8Y
	0am+2FRGTSR6uHkWUEoOEaspZOpRuGpG2BNqN0P5s6k8kQ5ZZrobjHNH2Wjxqe8I
	MV43xaxdX5ufxTp59vnaROkaeHR4gNptp+w1I6g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6Mb0iLxEL3WNHxbpmvCQu11i/Zh6QKXa5iT653y6ygU=:PNANZiqE6cEntRcKgie8K7dbFYnCIwz3EL5/tyd2jAw=;
X-ME-Sender: <xms:OoQSa9wtLrm1cGjlODKgraHhPYSh4Ro3ONkrzcOTBfDuIz9kZBkzcg>
    <xme:OoQSa4ECPEBSLvkE-KRfp6E5aRLgMGPHPbIGc0g6jee1Zb1Vfu6dDmGSpy1aoeR8Z
    hK3LbPv8kAxf-YbQrXuGQjuCtzZBHSpBeFFJXqMfULb04CVlY4XgAax0g>
X-ME-Proxy-Cause: dmFkZTEI+GvgqjlvDNHrcVmqw+bANnM5uYyRP0vfsrl8peJf5FymGP1tDo7AldWXLeUMZS
    0UVpY3WZR8O9dNspkaUVo+Mcy/lVIWT+OhKNCGU+XeTXTTIKgTl3wojp5x6iw+xXjh6WsF
    qzm4uj35zf++fpKUbau3CblS7Yyd11uiZqroBIijeVXLLB2QTbXc011+MIKLkzT5DHgCCP
    4Rd9Lm9xAIzrW/n3BEEP/xzofcVCionNKYM/F/vLxaid51GBC2A1deinnkfA7EoVc88q+Y
    Cz+ijnDQtxT/Hb2YwdNLC0ZuUzwbPY/6uANbQB7VcK0Y/xwOSE12A8CVpY/cXRyxc2WtJM
    AK/6EymRVoaT5l09Th++nLNSCDrx0qliyQpS42iNfOpJCgHgAssJZUA8n3SiLm1ufC7/F9
    KnDaXdya47m1KVJ6wdzumUHlyIShPPGz7VeUU74b5geC1kjlajT1EpCTQAj2oKCRxFccPm
    j8OElKs17MW/rL/Cyf6ad6ORQd/SR+ylYAMOvKh1ZUj/+99jKcMevmscwg2/PClQz+jcdl
    3NHSeDHtnCkXLPs5QtDb9/N42kOtRsSWJcE0v4oeK9qEiPOfPMulOYXmdevYJbbDREdIWA
    XJ2wjjuIACLLmXD3amEhjPQDqo0XasVR/6CZH0Mp5wAgkNpYWKXLvmBOU+6w
X-ME-Proxy: <xmx:PIQSaxywUlz0lWaaA0fx-O901Y68g5oGT4or9koH3UFFFx4Cuno1UQ>
    <xmx:PIQSa8NCbspn1RazkGq8yWltVlpyhYoYZ5VUN5RmRV9xOkB0-Oyhlw>
    <xmx:PIQSa6UVuvSlvD6TYy3y_08UncO9StDZhDWmslpRIeY-BwuMg-bMBw>
    <xmx:PIQSa415l2s5_ZgIS4Bi8ryRhw8QsGJ8UmAwUbXD-jeprQN5SMHVVA>
    <xmx:PYQSa_R4juJpq_c3OTMGz_TZTiXNl91msv9qscjpb5yhs535QmZJ5pNR>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A68F5F8009C; Fri,  4 Dec 2026 04:13:30 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AV_zQXqS0y0-
Date: Fri, 04 Dec 2026 10:13:10 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 linux-renesas-soc@vger.kernel.org
Cc: "Wim Van Sebroeck" <wim@linux-watchdog.org>,
 "Guenter Roeck" <linux@roeck-us.net>, "Magnus Damm" <magnus.damm@gmail.com>,
 linux-watchdog@vger.kernel.org
Message-Id: <c1348583-2092-498f-9b30-58a05523c9b2@app.fastmail.com>
In-Reply-To: <20261204081949.3794-6-wsa+renesas@sang-engineering.com>
References: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
 <20261204081949.3794-6-wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH 2/2] watchdog: renesas: add support for R-Car Gen5 SoCs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 09:19, Wolfram Sang wrote:
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
