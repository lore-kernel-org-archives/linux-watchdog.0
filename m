Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427008;
	b=RdH1jjTmazDdpzokhazNG/dzR+PE+yI21xaIAeUcwHI3Gd47Vqvmfx/y2FaX5Jk5hklA
	 rGWLS0S73Der9uQ8HhbGXxrQ0088p3OL3cH/gGyOWCPDLI8+MCnwulBp2hmm0fRIeAEpQ
	 6l9JGu2Hf2JFZYH+5GO3EZQx8ck01/J9MktO+PvdNETxRj3Iqw4CUe4HtmySmT8NRZdRn
	 QPP5cYXzrYRF1Gowi1Qn9yiMY3VaX+X2vmKM44rkcGbinzeAuhWvX0WFy9uqbEK4jdApN
	 Bj7zVq7kITCnkpifzQcreAMaYJusiykbeBfhtmXvpj+SdMHKCIdjUJkbkVkxwoj6rxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427008;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ZWcW+I6z+WkrKg4PxiRo9Z8p6VTL3UQFzp6cCklwBf0=;
	b=ZaXgImbi2ewXw2lpKtMdMdE9wLgasMrBYWebjeP0oPQ7uwWKpiPAMeOoO1bAm/rCTplU
	 VHRB0oS1MQWQvmYADTscbPTU3qwF1E+d/+Gcb6b9jhiSeXhG3f/CoSsenjR9cse1KaH4L
	 LeF/7dEpLptSP5/s9N/1IdYr4qEvHATUmg7KgzE12OSCGiUVZ7kwZhQDLGNE0T63VgfM5
	 3jqvdWjQkcZGR3VQ794dn/gVcz5Le7MBTKPNSMm+Y185cy53xlnFpU/Eo1Jh+9j/Y9B+T
	 8w0EeGeoBN1SpZmXmteLdZPbpvUW0mjLNxAGMRliWNQuYn19oWmwlMUIbRmj65JvmGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=daxTpPgo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PKOjpN1R;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6892C606A329
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 13:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6892C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=daxTpPgo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PKOjpN1R
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 71538138033D
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 08:16:47 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 08:16:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797427002;
	 x=1797430602; bh=ZWcW+I6z+WkrKg4PxiRo9Z8p6VTL3UQFzp6cCklwBf0=; b=
	daxTpPgoM1HfLLQIP4unt5XK7KtuB3VueIbUQAIUdWMUYdsX7o/t93fSQgCuLSkn
	Hin36ceNp1EjaDXCTCRJo8gi3e0mvqehVDDgjOEOumQ1LT2l21GXxV8cdkmQXNy+
	IF5W98QqWbemeZtF4eLdD45fUrohtFbNlnMpUxHIN1D1qZQ46Yf2zUI5VXpuFMHT
	1yyAGSwwStvpO4nspjmvi4WcL3z+bX8V91t26aAW76PVlwJ+5IuGnwtj5FaN2gaf
	rt9AaFde/EXqrQpo+I+Ek+7UahIGZVlOTYLMbwzlO4irNwsLJEXub/x3o/qNlyPm
	GDUR1ehIno1OygL9/9/jzA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797427002; x=
	1797430602; bh=ZWcW+I6z+WkrKg4PxiRo9Z8p6VTL3UQFzp6cCklwBf0=; b=P
	KOjpN1RvrcOSTneLBK3A4/c3STUznjgxQAUKOSS80o7XLi7TIU3tdlFvNlGfcqqL
	lHw/YlD3kzm3jV3nTERWY2Ch7mxnUtXoS6xrR9RsmmJt3pWbgw3vmXGzcN6UjI4u
	VrixiUdtrPl8Z36Ng7RrqGC3ouzujPG7flYGB5u4kAmo50Vg9HZ8GANuE4J0/SkH
	6h5Ci1vwt8/PQNPQUDYWfuQDpEe9FtMXKlCAebchy6cjnDAE9OW80mSzpeGEqiwj
	lvRerJRo4UZwD7VfKNy9PlsINxSN3sKIjnFAj8RN6UdWG3P7zFpZiFNXv0SuKJWS
	G8X5fzEGqCl1/pQjb8xYg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797427002; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXdhdGNoZG9nQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:jLz8MFa/Lr8LA64I/Gr2okreC8jwWrdXGfSoqzRQOacGmSm
	DcfceHQW3dsW7CYE50XGocNbLQO+dLbWgQIJ0NMWIUckxsYxmfx+92IDQZvEatfw
	BIiUNFfrS9S5mbBP7iGTxb6yF6MwBYrWXp2wiJGgnB0V/NjqM5kG8Wr5DMJzKbsh
	qdvlYT/5p3upy1RljNRNL1FOpkiUz7UAm+WVYg4RqzjcInNab6zm1MZDved9VkIe
	nneQDIURz0BZ8Km58qFJGYzazR0c6SVuWaHHubaQooZC5IwvSZ3NYml1sL2SUgl9
	Q3CazPb79aa51VFP6DKpRgJKxHzVZ3e9Gdn2EBQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Ay+QHloYveh33yly1w/w4QFrewM606q5pL7f+L6v8k4=:Reqp7btlsnZSp2Cq57Jkv1f3tV3ELm7awQ4mHW+GYHM=;
X-ME-Sender: <xms:No8ia3ioWl8iX0Ceo16xCx9aZNsOKN4visfd9get9W8XfUqDjan_OQ>
    <xme:No8ia-1eJEdpZuTwnpEMDfOCZi-2AQFOadNGn8zlDmsbnFfbwcyyXbfEC04br-Xh5
    HqWBU9TZFxHS1ur8KRt3_48WQRxbUEouqK6M4XVajC5_uMgLw76ymqX>
X-ME-Proxy-Cause: dmFkZTEAkJkKLGEFUV3eFrg35ZLzsmmyW3BRV6rVjOGoa4tSAWXmtLULQqLKAtyHPDUld1
    7KkaNhRp7SHxsAUpSNE6B5lnyfsX9cYNZ1G5XZBdNr0TMEvX72UAnarpE60KKE9CBuOb//
    A9V3iTZZ9LBVl7d9S2eMVVdjdnH0+EJDsb4EKMOR7wZrtFpKTc4kEm+yNqlBLAGHa8l9T5
    a94W84yfjTcDrQ/3VXE7YGilapIFGjLYSAtjj25WkIXC47KaGzPgkVfWjHdU4xwTO+Cw5D
    n7fG8NHoo6D0addci50t0PzAFnbpQpgh/dCBJvDSoCCWR3eaPNO0e/GMx/EqIREl32onbO
    Cwdx0n94jWpqqfoYIPdiRzX5MxiEfnrZlIaYmTWKa5TvJoPIq1zoJ7PHkrVnEH3xv3pHBF
    YP8dcw0vNyB3r0vzcJP7ek6aGnfpRivNCzFWomQl1Pv87wnchaOgS1mCcABp7ORpTWYRTd
    Z4JoA+5JpQ4dpvFUgnj8Mw8rKP4Rof5xEBuf9+DyKSA83P4UDG/BoKplCjjLWl5YgdHuxA
    g6zfbm5++/GJktMMlOdLMerMnqbuVs6eoxars4S+1Qgrz0FrrVXVzMAYtvcJup78nr271f
    XNc7k+OQ3QH9FTPLf+5lTwS19qVkLe+GXJ+Y/KZzCprcpC+l3lbts+FmnBHA
X-ME-Proxy: <xmx:OI8iazEwE4TZg9PVL4dBtR-1dDA21xqC_7pRLu_8pSfa674AtSVSMg>
    <xmx:OI8ia4ibFSfiMkv_mZaCvI5M54TafOdQ0ViQBY8Yei-rA6B8XjcySg>
    <xmx:OI8iawsryui5Y51ION5nTrSC0q_STvZJZoJ00iFok-ImsY9dWXb7sA>
    <xmx:OI8ia7u7XFufUMmlUbckH02sbOIMjNqxFAbvadyAieLrxxprn5G1CQ>
    <xmx:Oo8ia7347dBAVMzY3iUb2cx0z1YEr6Bx5W7fH8a5Vt44HTzvE3cGIZbw>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 566C3F8009C; Wed, 16 Dec 2026 08:16:38 -0500 (EST)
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
X-ThreadId: AimiqAjyM18V
Date: Wed, 16 Dec 2026 14:16:18 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>
Cc: "Wim Van Sebroeck" <wim@linux-watchdog.org>,
 "Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Message-Id: <77eb3d7b-a6c0-46e4-8964-7644cf872769@app.fastmail.com>
In-Reply-To: <20261216111528.5204-5-wsa+renesas@sang-engineering.com>
References: <20261216111528.5204-4-wsa+renesas@sang-engineering.com>
 <20261216111528.5204-5-wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 12:15, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family. They use a
> second reset, so add description for it. It might be that we find out
> that older SoCs also have two resets actually, so those are not fixed to
> one reset max yet.
>
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
