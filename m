Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215068;
	b=NZvBcz3z3WYxGMpxtt4HQaIw8Yo7s61p0WYcWjH2RGs6YVNgjp/iqW8BNCGjXvbmDUJF
	 DlfXXDae99y3rIfbBIwbXv9VYtz6uxxZI5aC5laNKQ4hJcmicYtF1hBvyW0xDKsH8P04k
	 O7w6V7lqB0hn7kyNnv+pIlptL72FWwi6kCkHiIToPMvIW6JgBjMfJLr3lQ6hhSCZwt9/n
	 Z9tzIK4EBanuvrNkrrfrvJTLZZoiOzvYCHkWFHmUj30Eqwy97JI3ZHPQGPQQOXb2cz1hz
	 rfwO4icKCn/k4EA1kmME5yNvAFSbugZlOStXnAy/GXmrBGut2qR3h4OxB1jM7fJRrLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215068;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=PUD83f2XttBrtXSdnorWWckogWhOKTEArquvqO850wU=;
	b=zctV9OUM+C2l062KH3Pa4qBV/YlMkq43SbTV7sg3VQwDbCjrZPA+Dk7nd6Y1+CfNqEyx
	 u0XSktthCah08xLdaC0n/zebNwjOjEPsowgzgn8SQGxur9CoxHOZEaAv+KJ1hEnDjhTBA
	 mKA12ikfiXyoBwMqJlR5RCGjZPHS0rwy3C57zAJHP4f0XpNpsxcdfyyK0X/6/0S2dZNOF
	 E4eeLDx7NsWEzgxF9GtrHC2DtRMXaZx4vgJ6TKeNIRTVtyaaM9Jvk5Xlv/6J+QmOnQ9Mj
	 gHbnuuN7PqOlE4o1uXDCADvzBB7bY8IY/LMsSdIJfuaftLDJQ6D7DrdWlmrTfu58GoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flygoat.com;
	spf=pass smtp.mailfrom=flygoat.com;
	dkim=pass header.d=flygoat.com header.i=@flygoat.com header.a=rsa-sha256 header.s=fm1 header.b=FeP6TH6m;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=nC8qyjn7;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03E7606A332
	for <linux-watchdog@vger.kernel.org>; Wed,  2 Dec 2026 12:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03E7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=flygoat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flygoat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flygoat.com header.i=@flygoat.com header.a=rsa-sha256 header.s=fm1 header.b=FeP6TH6m;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=nC8qyjn7
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id EDF1B14000EA
	for <linux-watchdog@vger.kernel.org>; Wed,  2 Dec 2026 07:37:46 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 07:37:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flygoat.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796215059;
	 x=1796301459; bh=PUD83f2XttBrtXSdnorWWckogWhOKTEArquvqO850wU=; b=
	FeP6TH6mSdw9Vao7Fb2fXsTlsjLvtNW+ea2ZVWHX/vQZIVFWhI2VtU9y4nqpBM65
	ukKDGrpHM89jkh2aZWkUBwQcA3wejDKTBO+7/n1VW1rFDFTLOkaB6wYHopJfbWIB
	/zwGcxjKmP/+g35C88rQ54W/cAjdw/ETLtDswLvt7IyNjgpA9UaZfC3eTLWu74RJ
	Oaen6fEjEvkjiCnqP4ZdsBdaTsBv3af27uWohHoFk19KIz2EgK4g+CIatN/tvikY
	dA0qvqdupcBBj23lNAR/CBWNZleKxIHYGSz+2QfJuuJyr60cDBYoNIsTV4OSKBpc
	p/BEhVdsRvq49JdYT6lo5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796215059; x=
	1796301459; bh=PUD83f2XttBrtXSdnorWWckogWhOKTEArquvqO850wU=; b=n
	C8qyjn7IMMaqpKasaoAkFjaAidamjzq0IKcDs+wj4PJ5GURZXxwbQy3DKM34f6VQ
	ByeVy0NaqHQo2qmdIV1KAQ4+me8ISa9K+tj0jmdM7dz5JPc7SrpsIlF69Gz0dRvb
	ThcncmiXdnG5uN+idmkFqu1vJkjqEVniJo00g5xiqSGobidUuyvsx2fN9RS8f69v
	58VLboUorBF/IRYPTFmJPdIDPJp9wimgh83YjVST8bcLs9X8I3NLoubVuEF5HgaG
	FnI0+Xacb5oeiJcmQCZsbg3+y4HLqWyW6UYPxATUA6lRtrguGDtAztWuA/lPE2xc
	3xXwVWOXKZTpZNFGVKNeQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flygoat.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796215059; d=flygoat.com;
	mf=PGppYXh1bi55YW5nQGZseWdvYXQuY29tPg==;
	rt=PGxpbnV4LXdhdGNoZG9nQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:nU2xWSdV8XcKSpeDAlmegXRdGKX3PDv9Uw6rvapqqYeYCWe
	FGf/Q5Y2o87pVG64rva4Kxpi6gWj8ZqYzceehWlwIw61uYUzepJYFSK0NnITvlgs
	JrK7/ttYcnUFtWpuQCylp9pfz7pYbxqazBeMMVczO+4fEiV/zS0kkh8i4TrHPY6p
	tbV5QderUE7x1rXUaJwrwA+Wh3o0EXOeX8ZCUQ3FTMP5yQj1z7atsRzxj5Tegy7/
	BtBKnSQ0mZ/VhbHnIgKFGTuUt3HlFj1XzMAvqwxi98Us5d7NQwzAKl/8ssQzpUYX
	6bN2WCdkzRkOeVolCpmmqg2V95iVe07wt0G7JWw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TuMA72abL+UiZ+q+J8256pRArhSv6JH+Bk+YhT2D0hg=:yYJTw17BPwEgAURcUNWf2cyWinT2lQM4w1XEZpZJlZo=;
X-ME-Sender: <xms:CxEQa0glRXnUnZQRU54Y4B_95xVB3ouIIWRlvLow61GumvYwSAjmlw>
    <xme:CxEQa31j3muLktIlKEGlHlo9dl8M8hfchDu1mmzLAK8TcGbKfHM0x0Kzz6HCVQtPH
    LufPsbNa41OxBCSjCl3c0HGVmdH_lmRGk-dG34wLC17DxXMxCpSvvn0>
X-ME-Proxy-Cause: dmFkZTEbQr+OtH6Zig2EbpubS5BaUePfsv6czcsC/WFVhYncdjGe4CTYc0Pbhq8YsSBS2x
    /WVp4U79kPxTTewmw7kZ52loXEWLfNSqqDKQBssGLyXZCpKDcKMcCMT5XJxfuOWgBKW+pQ
    ZOQ5Krrl9TxwB+bwTlS28ViTSS0IUznbU45tXoRhz1KIGkUnh1H9YvL8HeuVpK418lt5/P
    fjpCM52SfUzYGbQ2O/0q06kBQlCvnIjC9mtL6/ZUrpuQ6vTFMKY1AetMJySfcF5Mh41/EX
    0m2yjnhixtZFioEkofEdSUHBMn/7pewyUnNhrtHKT9ql6Lv3eGo+wScsUUXU1cUnMO1UAx
    SAJdLohV9OTnkYT/SZv5BQ3qdEUga9BJoysKEptGDLyQKyYW4q9/Ggg93CTegj+IjT9JTX
    s7zBYYtt7QNoHmaTDm2XXk1G6PZouK/+fI5NEHqtB2f3sAwL0hnb7y4CC+e6xZwYHEkCoq
    r7w0c3ZaWeqEjEV3ottrC0reymAT3PrDOB6UItha4NwQsHdV6PtsqDCTx/jm1l0Q0FOV4d
    CG0M3dWUdCQ1p8iF+TLBPRNrFdNvkpQGu2G1dkJsPFtAU41dXypJoc1NPoQZTbWk0TcH0Q
    EvfxxL3tw9c+2qLK24aR1Atp1ei0OEshS031Dy65gWlrv3zUw2I5YI9c5bUA
X-ME-Proxy: <xmx:DhEQa3GQ7J9q2YRukc4N0iqK7LFhI61fEq0d2UrjKzxvQHp9jkqo7w>
    <xmx:DhEQa9Gh02QMv8Tm6BpgU9T2nAd45qV_O8w3hJ3tM9N1CZbsAwq28A>
    <xmx:DhEQa33LyMZ3BILvG6m5H5Ue-eZ1ayq_-PrBCZ4LxSxUzci8nOAT3g>
    <xmx:DhEQa3eJp2l0K2xW9UtlNfaELEAO21cS5dp4zWPGjkKQ5j1qz0d9ng>
    <xmx:ExEQa1ocoqCCWxZBvd2AaB4fRhQLMh09bD_PYg-zP62yn5m6My-PSxjf>
Feedback-ID: ifd894703:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 95EAC2F8005B; Wed,  2 Dec 2026 07:37:31 -0500 (EST)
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
X-ThreadId: AWZluF2aSLz-
Date: Wed, 02 Dec 2026 12:37:11 +0000
From: "Jiaxun Yang" <jiaxun.yang@flygoat.com>
To: "Rong Zhang" <rongrong@oss.cipunited.com>,
 "Kelvin Cheung" <keguang.zhang@gmail.com>,
 "Wim Van Sebroeck" <wim@linux-watchdog.org>,
 "Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "Huacai Chen" <chenhuacai@kernel.org>
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>,
 "Icenowy Zheng" <uwu@icenowy.me>,
 "linux-mips@vger.kernel.org" <linux-mips@vger.kernel.org>,
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Conor Dooley" <conor@kernel.org>
Message-Id: <b0541def-c5f0-4207-b0e5-8eef20e331ec@app.fastmail.com>
In-Reply-To: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
References: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
Subject: Re: [PATCH v4 0/7] MIPS: Loongson64: Add Loongson-7A watchdog support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, 2 Dec 2026, at 11:19 AM, Rong Zhang wrote:
> The Loongson-7A has a watchdog compatible with the one on Loongson
> 2K0300. It uses an internal 50MHz clock source of the PCH, which is also
> shared among other miscellaneous peripherals in the PCH.
>
> Add a 50MHz fixed-clock node with label "pch_misc_clk" to represent the
> miscellaneous clock, and migrate existing miscellaneous peripherals
> (namely, ls7a_uart*) to use it rather than clock-frequency.
>
> With that, add "loongson,ls7a-wdt" compatible to dt-bindings and the
> corresponding watchdog node to ls7a-pch.dtsi. Afterward, enable
> LOONGSON1_WDT in defconfig to make it work by default.
>
> Tested on Loongson-LS3A4000-7A1000-NUC-SE and Lenovo KaiTian M530Z.
>
> Since the series modifies ls7a-pch.dtsi here and there, it also fixes
> the weird semi-dec-semi-hex style in ranges and reg properties and add
> the missing #address-cells = <0> properties to interrupt-controller
> nodes.
>
> Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>

For the whole series:

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>

Thanks a lot for your effort!

[...]
-- 
- Jiaxun
