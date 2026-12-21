Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850311;
	b=nFmzqnOmFAcMVwMDUR4lnfXIEmZNqQVSiXMEpbzbQHzcJDX6r3B+dZ/DLARlk0HHdKQr
	 yt7Q4wsWKzSOLaVjHLN91xQ9UKa2cIETZjrWto/RxFh3uvsRtunVZkb+tl7vIhan+NiTz
	 m9d3UA1cW36je64rtkmWy+1UkZaFJSreFYSzFsTsDV6qNhZ+YsY9Q+AvXkZYX7p/IO8nK
	 4TBFZs1VDCrZwstyPaMTKY2sL3Vozsvf53QaPky0IL5FmdlS6qoI0aMEX9FGHQ8kC5j8i
	 0KJFvkhn22oFhNDmybffVZ+PRTa9lBY6ZwPchZTHxZbQN9Q/162d65Y5v1R/oASdqNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850311;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=gSHz4xYyyob7Yv+onY3C9uqpvn7xhx/8MpGXw0kLqNQ=;
	b=WCVTm3B7h8qQtqmW7E24alStAJ3j/BIfYqHMwDW8Tl6ma8s2iTdJTtlPP+EdB6gDhD5n
	 p/cvpHmZ4Ag3uGWsWDoEWdFmkJHpRc18IX17aoSRUXu4V9w1CkW0ie9jnoKwp/FRmbsVa
	 VhI+TysS2ct4HWfqZZz4ruv/PEYL/VGCgvy8/mv1F291Ve0PBxtQCk/GXpi5oWD63M60+
	 sG83h+Ajaq++8lzThLfSkJCSjCoN94VeH8VE1YmoaGR2YUyTN7kW7/L1pMBFZ23HXhpVZ
	 UPuwO9OChnLTfWB2eSoUTHminIuZd6JxxVHwoqBCrJVYo2TShJdYuiWaDMl7ZUOiS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=bOzYKCZY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2hhfKF3j;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31782606A31A
	for <linux-watchdog@vger.kernel.org>; Mon, 21 Dec 2026 10:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31782606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=bOzYKCZY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2hhfKF3j
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 5ECA7130060C
	for <linux-watchdog@vger.kernel.org>; Mon, 21 Dec 2026 05:51:50 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 21 Dec 2026 05:51:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797850304;
	 x=1797853904; bh=gSHz4xYyyob7Yv+onY3C9uqpvn7xhx/8MpGXw0kLqNQ=; b=
	bOzYKCZYtmynoNElLGIBIYe6xx1q8DOSPM77gr6kQwavd5PsJl2y8XmqIlThPJcf
	7Qbtm7wz/ZLomXX+p0RQ2N5SC24ILbda26OVlmeLaUEuh1kkZ6PBHSwIszhVyCUI
	k6bw07aUVFCw2979h8Kbl0lwKgzW5nN4K4yYWwiWyC4hF4ii2rD3561U+CxPei9o
	x4OfgsKkJcdC92uhlCRbWNOw/UhHbgAMahfGbzBNJLL02ybNcpTsFv1706KVH0hd
	Jjd22DeRQ4gDyIgDtm5Pi4T068YSRPPq+JhEv00E7dp7RrjEAQ1t822YReir0WpM
	tXAhRSS3BptHhQ60Bo35vg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797850304; x=
	1797853904; bh=gSHz4xYyyob7Yv+onY3C9uqpvn7xhx/8MpGXw0kLqNQ=; b=2
	hhfKF3jjmLg4NrpfQc+PBTlNvsxourYQ1eduVUfmzGbIryrKUB3jekMi4tFZAseC
	JyY6x7LzPM/pytnaYbAFhxQfGNo+l+vmuJSp/xrg+e1ySzozAv12f9WMr+FinnwQ
	PVATkzpSVMM01jxX+avwopdktD/rDfxaA9opvOX1wxMXuuNr4rRhnlPvYnGdSP5T
	z8XzR4wSZdJwMME9W8jQmvlPhSCieBm6pjvWyy9P51Ow8Z9hvy0AJeN2BqDXxrL2
	OGRyfg/rjBijlMl2ritPw7rqZ7TiKjFFO5wcK14e3g9+gSyEMTigehT5sDCR8L/Z
	2EwHehoEJkcwMU2qh5Zdw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797850304; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXdhdGNoZG9nQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:QlaII4vjadsy58cLjEr6oNXAxyybFaGu9tykVItjmw/7pGc
	2sReokp8i80jvtBZeDhQWGKlBt28WGIuaJCjvWKw0P064tkA70x9xW9W6BPc0de2
	eAlSoBZ97w4mAToJtTVystFhL796hYRzEIfV2VhIuF0IdIpZw6rNUA34koFcTkyi
	9ZSTdsCLmbR75UzhI2yQY4Qw6abhaudlYkxiahm8PQvG1BUfb5dr2uglU3Yzqy7H
	iiED6utdP8jQbNJwL0JwQS4nKIkktM1YQhHBRoy84kW9xHRrL9XZKRjamw1Lx7xB
	hZdBQ0T+MiU2RUAcCGdJ1n5UXZ3UOnWu50NQWMg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cb7pv0YxKVLxP+hLA6LXu+lobOyJ1yfziobwOvDUbbE=:C3YS6OhPfe8WVQV7iV1r+HjCZ2tdx2dAe+pLq6SijrI=;
X-ME-Sender: <xms:vAQpa7A0enok6KHIkMdzM4edNr0-Q5lnJNQQhsnygWtfSFcbS0P-lw>
    <xme:vAQpa8ViLf937zRcYcrnap874VO5dv2q1MGNG3yk-6XH4Ms5FHJaW47rtyl92Ob96
    135b9hAX3BZD6WH1kTkVXaau75Qb3FJ20vIfocOeZAkvhSRc-s0OOs->
X-ME-Proxy-Cause: dmFkZTGIkkhT4JZ3j7yVZp2wzZbS5WZFBP/UdObhbuWW6cUNu8Jj+6rVp+q2C7eRlqWMAv
    mM1gGl58M9UQupTGuA0I/8TtdJRCj7yhZxGDTVR5NFf01TiFneD9BughFFQG1Ct/SlLOvJ
    na8HC8tCo8HLRCgTfHUakaNWJgq3ngv0x61FTEvnxrQZmPzilCDpZkUi6P55sfkZWbr0MV
    ViuZTAWTJmJz+uYWdBC98JxibQfo3CmDC4jf00IGG+9P9WUZvQhbi3+UVq/JSx84XlC7sQ
    yKS5+16PfTVXDB/8awZCr6gowCM5VlN0mQN8ae/ugGraMyQcL21XhnNsAi/DFMUUJhzLRB
    t/enk18RnfdZvnYs2TJ+kpcGU05aReMEBwJvcif+fvjkqmG0KczbXD/A+McWsLvNq+PJ+M
    /WUNY8HevtW1OUfc4uFzuIJyqBbBOjr6FqH1G3Lg17ItdkEJhT4n51cBuW3/ShdaSRKV1+
    b19HyKRXOtC6lgdmqH0iB6SUa1Rd+sI7gJejlUPXHH9BwDh1sSl9uB+g2o4D7e8pBD+utd
    Rq9jvDK68aAOdeTon4AsTT9LJRVNgY0PGFOBNONrvjmsBDy8NkBkMU9FaizFKJ5Dkr+VHA
    85QC17cMT9wVZJGyhejaG7SGmqRZL1JijJ5IDjk86QVrkBjAMT0aMqK3uo1g
X-ME-Proxy: <xmx:vgQpa-m_HqfFXFPQ_rwEJnprqM5UHG1Yo1ThVkcWtyv0UpLLC4KBuA>
    <xmx:vgQpa-AcwYMDAq5l7LAdcjmUj-qw6HtTLv0-rcIM_BO2Y9ieiuNAcQ>
    <xmx:vgQpa4NNJQGMBesatRbeWjaYNo63LrVVSEUrvjaB8baDeM1bGdpDgw>
    <xmx:vgQpa9M4wnH8CBrhNazNLjTAMwS32fn-R96ccRtcN9xjti3BjYqBmQ>
    <xmx:vwQpa_VuhEOZJAc9Ei7mqthkGIaYpFZttlm3X1EhnfhGaKgQ3al_jE3k>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6C32AF8009C; Mon, 21 Dec 2026 05:51:40 -0500 (EST)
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
X-ThreadId: AF1Np5ngahNw
Date: Mon, 21 Dec 2026 11:51:19 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>
Cc: "Wim Van Sebroeck" <wim@linux-watchdog.org>,
 "Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Message-Id: <aafa0b7c-50be-434d-af9e-17c087ac6605@app.fastmail.com>
In-Reply-To: <20261221100423.4268-5-wsa+renesas@sang-engineering.com>
References: <20261221100423.4268-4-wsa+renesas@sang-engineering.com>
 <20261221100423.4268-5-wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 21, 2026, at 11:04, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family.
>
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> ---
>
> Change since v3:
> * add reset-else branch for older SoCs (Conor)

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
(let's hope my tag can stick this time ;-)

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
