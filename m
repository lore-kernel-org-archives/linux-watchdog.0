Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427583;
	b=Uy1OJ61YHUqCTYtOOAQ0HG8Ce2A1M2kqwutsx7IPkpP8tyHjNcpHje2YMN5cv/ByMiV+
	 mfpJZJjPhW+RZ80swPKfV8onWPgH/7Nm0iSx1nkWeKXeDcMAlqz8Uah1ZabAcUEGjsvgA
	 uqBI1cUA5sQBg3WCusb8pnNbzFurSl6OPdDU+6PeOlZLuuARTvhh8OaV62UudFAsqiQVa
	 CUqRubNu9Y4lpH+20vh3FwU6H1+r2uAX83TAsD+/xGAhfmWtxdV/O3vb3B/HwLCvi853e
	 PYNZWQV+8Zd4JeKc1hPRhkpPiWhh+nvDhzsI0Q4SEqXSrxxT2ozD2LKV03vbkSXLL4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427583;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=akzfnVLwDIgIFb5QWA0GABp71X2/7TUqkvpuxdEz0wk=;
	b=eCvxLN6S8qM3de/SONzcS8f2BmlQhpb2MXoWYoQb8TgZNqXVG3qMHFsKZGA04edegEp9
	 XBXNzsegCiKTdbEZR0by5cJgfaxb8K5pSiRwMJz9a78U/te15y33sPtlhIxaZihhj2CAp
	 it/e1SoUsvaq3emknMpktqj+BvH/56pvXMKN2Kkv4ezd7oI3bwyQIUzzJg/WV7yDiL+8N
	 KuFkJ4S5FinxyfTyvIpMbnuRMiPk4oCBV3lmSd9bhTWbVuVGvvLyuyOdzMNlBEriIkv7o
	 fRbcO+33VSL4enXEMlRd1kCjR77carLs72WX172ddY9c+J78mO3II6nJUs6hSAyp64Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=dPoGRXlE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NzX8xmF9;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE70D606A324
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 13:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE70D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=dPoGRXlE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NzX8xmF9
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id D0EC0138032B
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 08:26:21 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 08:26:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797427577;
	 x=1797431177; bh=akzfnVLwDIgIFb5QWA0GABp71X2/7TUqkvpuxdEz0wk=; b=
	dPoGRXlEzR3Ug+7bX0+DadGbcb9HY5ZaWoCFCe2YOXoM0U4AbRB7SZyY4fQ+iWDF
	mIOTyDxQPRS3F8M4WhhHfSGcOkspD8d7AzhqUxDyB4C8Vg2n+X8QKnGurUP7c2fs
	zDg2ZXKFa8C149kM4Lv3UJIHq8hHAAHlWyM8tSW7NbDFsou2r2PDVGvRX/o0Y9eE
	e+Oy5vgSjBonw0J0ZwJkmkruM47FSHrzS2tWNoEGoOYKrYKA0ERZKQEZvh+QDpjq
	2LqUgB7R1+bf7pBlVnGPIKbINRFF47Vu16QBR4v1AN09RL0p+142ROt63Dhvkufj
	Aiy2824GYGQeCnt2L9VjRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797427577; x=
	1797431177; bh=akzfnVLwDIgIFb5QWA0GABp71X2/7TUqkvpuxdEz0wk=; b=N
	zX8xmF933o05PDkownjqDYw0XY4MdKSUMcMD3hdBHwEOt9Bj6vgCUxvlLVCKNTs9
	Ojv3fTtsEe/+PLJPUx0sk0+nJVQylPKhcdywKYU4xbQ6HFSy98ySksIwwvuPkFyC
	YxO7U3U7NDCuP4kpuFrvvMNLw43WAEP9VSFZXywIRqzkt3KKsXT8IzTW4JPlU4Y/
	BcTSjtp8GFGdPDpJRRGHfVRddIsGheBFCIBq90WcZzlwaQWoGZyL12DMlqGiIrG+
	cNgsod+1xqtXQYbRTRzRRdU0cnS4aIHd4iDjUlnjtM8y9dmLyl+7gZ58GqVbQbmZ
	Em8QpSaE/Od+pnWlwxNtQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797427577; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXdhdGNoZG9nQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:C3zBlxE6ugaJ8Jvxsy4ep6cjmEJWFFfygSwi8jFhQyz2sNP
	u6NNh+MCxwX6tHAuwRJV5rQjq1JJIH/Jcr5+gAKPv/tAYczXUfeedJv5f6KvILa6
	/1XyRCQ+sHhlIdSGXv8F4TpctYyjG0Bi49g5gI3wsjG0bwKjWxItaQNq5mGa4oqT
	LApb2K2Zi+c2tC140oKBhGHLlvuVas1L+ElG2owgtQzq84TI5+8yR3e8vjt4Pb8N
	EW8UXTxZwILWKY0wnHv59uspvCC1wmqX/1ZcPzJh8BWLnvu5xADf4Bm/3TjbYbOr
	crkHcMf6s4bDNDJZ4t+fZEsRlWeeqrFoywkdOrg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6dPqUhY9aozQ5fHih+43ufT94I2J0s52HSDQPFiKswI=:Qbn1pUrrHTMFSu3rEsSt1R9JJtQxbQtOcodQG+kngTw=;
X-ME-Sender: <xms:dZEia4MwWRw4MLURGUtpB-4P2vvlXNZ2is_KKgr6-gV4t_az2CQ9Pg>
    <xme:dZEia5wt4mG_vlJoZWRxhWI81emOf1A29nTKRNpiFakg4FDLVeXgWxisiyzTmQ51d
    3kH_ySgdWY-GJq1oJU-dKZhR6VtX67-5RTnLply55dczaS5zAin8ps>
X-ME-Proxy-Cause: dmFkZTE+tiipkZC01dTjzQjNTZqBsSyi4yXrlxQTAM4YPAivVU8wk03kNGQczpf01O2XEg
    FeOOirPMlvcFyrG7HYCxVVbXK62CRPQHl2Janj+431b+gIROa0fSBsDv38ZK5U8cCCSOA2
    lZK3jTUiEbY75NTHqbP0WJoWLxFYDJDFX5q+41GaqClI04AnZoo/on1zVJ5mOiUZz5K/51
    cLx9Je/0U2Eqvjpkzt7U6o0Xtf/V0QUMWnpkQYa/OhHcZSUPGGyt4mvPCOg5j1m1KKIgXt
    qIjocBerwUK7wsUL5cHXsCF6e4I9KhRyh9p29V5q3yyN4tIZjsUPGx3tE+HdnaNgGDBtqf
    eupZR0C1r9SabG57Pa3HIlU5YWg2vj+e8pDbqNSbH7kjhmgrFrudopER5ojTTCB++IKDw1
    PebvyTTItE4Bh2J0mOFmIisdW6/8YRgyC5zYTFq6vM9st1DcBzhSANpBezLfPVN9yTJzzO
    t9yyaxcpyESGN/J37klDv9f4CQGqfUcwSk4spmTZgmk0d7d9+hDHinY4UQML3+9znQcxvY
    e9VtzC0oXaEZgwr9CmfRsSex5zP8KTgn6tpLfU9IzvWIYyzBfPSYG/hmZcHCiIkr6SkQqW
    4iGd++oNTxl9W6q9BFBEV4XgVW+izrmVT99nwDfLctbpCbUWkRBnFLG1/tbQ
X-ME-Proxy: <xmx:d5Eia-wAlhWCZGs3dWyRfLlewXKNB_KsC56Tt4r5uphchodjc_Ccww>
    <xmx:d5Eiayd9tDll-8yaXT7d1pNoceScaG2thrfzK0t91AnGE5K4kz0AAw>
    <xmx:d5Eia74VuXWZIfUJ-wR6kNQS4SZC1Flp8SvYtDoGh52QP_Krn9GIVQ>
    <xmx:d5Eia_J795oMyKL3sd0lkIsvNYZIPNjY3m8HHpTHKx2_g2VEfS6mKQ>
    <xmx:eJEiawhh2mlY93Q6G8vq6sTtIxDKDtC9HEYtcqBPDp2O3X8lxNQCPoPc>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7654BF8009C; Wed, 16 Dec 2026 08:26:13 -0500 (EST)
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
X-ThreadId: ARNOxkjhgMCB
Date: Wed, 16 Dec 2026 14:25:53 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>
Cc: "Wim Van Sebroeck" <wim@linux-watchdog.org>,
 "Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Message-Id: <0c83c4c9-0ca4-4ab3-8170-f095e9b49513@app.fastmail.com>
In-Reply-To: <20261216113109.5510-5-wsa+renesas@sang-engineering.com>
References: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
 <20261216113109.5510-5-wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 12:31, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family. This instance
> utilizes 2 resets, but only 1 interrupt and clock.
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
