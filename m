Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375594;
	b=rnFUBEddU39q9UNBBmwkOaeXfO/vCrbD2UDNrkTTmhqgdRCaddpNnQG7DqT/vP7ecAoZ
	 thSbI+hQF4JRg8Fh8xnRYQOTzHkC2eiHS2yKRN7iUhk2FXLZdHpa36fHNpNl5qnS+QRC9
	 JJgPXFOgWutxwVDGEUdLg+R79VO4ybA4vLHR2lD/3cx1jt+L0TRLSFh5KR1aE0INsPLur
	 +an46om4uihB8OW9a1dvXXOEKOb8bns0UszNsqumuDDhMW2naH4RSKvISzJ1gASb0o7aC
	 akwosaN0uKGvJI82JOupdTHqkrYEdGYBHSEbR3P+aOie++5JSvicLSdFfB/RKgcfOEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375594;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=naAwBT+xbt/nPK1ClOg+rtFQ4V5aeC7J1sRIquN10ns=;
	b=LSJPKUFV9xLFu+XSV9B3mh1rt/QStjBBniWQUlx6dawvF3BkvvSvkWTF7MKKL6U/ukXQ
	 PGDmNXAzndxPs0rNbjHgG/4WNaZiq8SyLhhldeThujtWDa2g9DCIT18I7yvkCyk3I9a7d
	 HsoPcTCMvFH18ZeY9pcm3OSjKDiO9SeqT6OAWscGGWdh9NgqnXCp3cqvsHBje8tBC7g5m
	 tu64cHkXIoSLEemLMQk+AKagNDAEQV5NBq2W/hQUDEk/wxInXX0XiR2xpN/4cim4KTYzu
	 Dlfe8ljbot6/ArGqtw4ncr94iAGxG/+BJhRuK98AHe9XcMAlQMEhtZbvbxYAl54rq7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b="HnZO/Ac8";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bPsy4iCM;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB809606A332
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 09:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB809606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=HnZO/Ac8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bPsy4iCM
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id A52F4138021F
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 04:13:12 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 04:13:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796375587;
	 x=1796379187; bh=naAwBT+xbt/nPK1ClOg+rtFQ4V5aeC7J1sRIquN10ns=; b=
	HnZO/Ac8DgjqzAVvJ6PMQTbzpt+wWkNINTfI5A1C1+FXDMgRjwKr5c7yTM5lJ2GX
	OyD+EM4mHLYi4gDTxLNHhIdLebW/4jFZOZ1pmtvLBFgoUeAhHkGGZ83LKAK5+RF7
	gm81UUoe8PxF9mLWvK5NuY6aNIRT4KXTJERgMUi9GLepkC+lNN+nDeocAmp1P/01
	kA7nHu7J2BwGqbTyy3MPQlKvXxDT9ozmDXKXKT9njuwmkeNZp0heSqozL4Rxyw8S
	grrhIywA5JffNcx30pMzVtk1ar3dQO+aSTddUyI+6pw1JB0HoCIYxwqVwD6Fp7Hh
	F492Kdoa8D4WrPksxIGocA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796375587; x=
	1796379187; bh=naAwBT+xbt/nPK1ClOg+rtFQ4V5aeC7J1sRIquN10ns=; b=b
	Psy4iCM2VlrhIibr57Gs1tIT7gEDmixgHOSCMkpHkB4A4eihgKsbI+yNTezskm/Q
	QURZQqvE6QaVvzW+8osIZb7jDH7MoyVWoWR+uj0m01cuiQCC/z+2xlscI+A/BFKX
	9DtWUKrnJ17uNSFrRjdMyJGP/oZl57wWvK7CC13Ch8VGo5INtr32LbIa6nZ6wuKd
	1UfbNw/WYjt5GtE3TeRQBuPIQXrX9ZzAbCSo5hF3nD0Hcgx71kQ4deCS3vCZAAEY
	/1ryCtiRIVORknUYKq4ihzwzEIakEPmkeatiJcZdyUiNQZ5tvb34D7FyYkIEinEQ
	FyX4Gmy2tPAXPOZzMjB3Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796375587; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXdhdGNoZG9nQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:WW/k26OGnTb+DEmln/vVDNEFpWHWetRDQ+1MnTqiOkK7Ohv
	J/pWmmqYG6RnovyVLHUgmsHe/msK+iz7s+ITdRf+hSIKvrw8r32beSjDjYRBnMWi
	FXJ0dGggOIm0t2lYmhdpAqteEwS8nb94bOeG8u7TLuspeFBsTOMmlfXypdK/vcE6
	3+bXh6x7B9wUvBwIowK5p/SdW2GAWV98mhmnB4eocZtmHJgw7fRhT+wTs3UAw7r5
	zRtY+xbc7VfSzwELK1HLzLjlRqRgwyaVQK4+X/uXC9fwbf6M8ypCCnyTcWkywZXU
	1vLR8wofz+J5k3nGHpIapwuuwDbfCCKj6s/KoCw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PZYpAIEj6XvwuHrXQCCPj/9od27YUxg7gBB2FodLwf0=:WhGroQbVe3wZV8RTItCn0gneB5VsdyBdsNH/0cAQE/k=;
X-ME-Sender: <xms:H4QSa4e4EPOKJxK6QRrKNiSrElFWEBf_dQK6zByScoml2LPGo5xc2Q>
    <xme:H4QSa1Cv6o24nrA-EQwQ9XSmMMoRdpbMxneVAp8bZd-_ERKABsLBXZLvWiZ5tsPoU
    59iRQNWO2ue-Fb3NVApCvSosz9wywl8LteIx9EFSib-fmt-dTknv_V6>
X-ME-Proxy-Cause: dmFkZTEAFF5NGClA05KLrQpzln1A9zhQk5oRq865XDIydzz4K/2JmS4763S5DSmJFAmbMw
    YmMLSARG2Bzj9p7tu0hfYG9ftljJwua0EDsESYO0PLgS/C46z2dvOqjADDP2BH+m5q4Kpj
    ExKCbAXTAPKS86tY2TXyLqC4GiQPt7LqkCi2xBSmkpwd+IoN3zzil7meBNjVidSJ4JlNHe
    pgOqUhJpbpyB+9StMuWNJkrjV+07osJuGec3ZtA1B3FJCGrPXQbFI3hSRRE1j7sAQtWZcB
    vukqQLxbFk8jogeLnipWcJW6unq/MDvriE/KJ1HAE0YGP8CxGhFzTUW5zNJQKKPoB3x6m4
    N7HYEjncxObnUTHHACG1XCfULs0yKu3Dz2pRRNCF8/mkTvjgFOdelyklzPRK5Ll3v08Nfr
    uqYrfmEsW4cNth2aek3xGJnHjWw09UxwlZNkscjq+FbltZQTVwPBZV0Uaaaawj1HBVRNUp
    bJ1W6/5GTunmEXDdb7PsUaeA/sRskjirEHxSKDHxv07DigDSZlUu+Y47wYJL5lHkqXrLzR
    pIvUAKJqKltEjEpB6/DCP0rxYH1pxiB/7E+g4IwZEZcM0ZYblb+V87ePcHHsistPmr9Cv1
    xCunNqHXNbJVj77g4KNhqmnd3hE8SyIgPT5ZKV9UZdGh3XUc8CVcs1sSe9AA
X-ME-Proxy: <xmx:IYQSazBpp7D48S9cV9Jxn0no4azBgSlKws6hpdl2pBmPdDv0p9hKzA>
    <xmx:IYQSaxv6evrcHRrgIUJ9y9WIcp_qecgqKKbBpORQQlpccHWzUImqqg>
    <xmx:IYQSa6KBb6fE96y6IP5-Dfie-GWzYRpw2_gXjNhGYLn4AnUWN81DsA>
    <xmx:IYQSawZEwti0Ccdxtn2rBA0iWyoycusEknqwL1H742Hh8-y4ZG_f8w>
    <xmx:I4QSa7xACaD8RUUFq9bmatjHUNMWGCEz08N4Zonbba90ixB4YsMzi0Ao>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 51D6CF8009C; Fri,  4 Dec 2026 04:13:03 -0500 (EST)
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
X-ThreadId: AgHwZ5soo8DZ
Date: Fri, 04 Dec 2026 10:12:43 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 linux-renesas-soc@vger.kernel.org
Cc: "Wim Van Sebroeck" <wim@linux-watchdog.org>,
 "Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Message-Id: <f89cdfad-6a3d-4a5a-8975-ce8b552c50c3@app.fastmail.com>
In-Reply-To: <20261204081949.3794-5-wsa+renesas@sang-engineering.com>
References: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
 <20261204081949.3794-5-wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 09:19, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family.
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
