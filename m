Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607810;
	b=T18pssR+IrkaAay/08jr0UG1Kw9Ja1qjDZiQEVqwMnh4G6JdW0ERdHeH/VCoueOB1bAc
	 AwFpl05rsTC2NmNSaq56RdjACvYoRKiSYDXhgq5DnFVH2Fny27/5JItq5atryHeKcuT1T
	 Ka87/gMtLI/aIghziLixQM19qix9fK0e4o2n1Rsft6x3T906Uo2pqVfsOZ6jDNh5sGfYb
	 C158i9V+sllH6gw/hvGakzo7639wBX5YR2JmVKUjxHdMD0h0GK+EFuhd7IfmJTAedYDfb
	 gehBZcNHYINASQOadLdR+0x6AzLQpvdIJmDFVMZsHZyT8+BSkFqCZPLJcLCEGEvorvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607810;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=VvsLgXHj90bfbfcr4+8cgISZy+L8mtJk87iH4+nNarc=;
	b=gYGEd+f0YSPywoTe8gVFr3LOYpEF8RJTAKGUIk5Aw2tcTG7tf3I8PizrQre9iWFgu1ny
	 OQMHY+k9sPOPgX4w3rbiQENh+WF6MU9Yceoh0Of5ws2cvIvu9bLAmIOJqtfexQiBbbw58
	 Iznbpt7MHZgodwkNO8yRXaCDTbCmjgZAQkzNu/tprMkjNbJWyOkaJIzAgGvyolvmG/SsH
	 bJOzJ/6JNBI2YCuhi8Xn4quv3nsz+8pG4Nf9a5PoWS+3kXJShEwXaAiH1QlzVywbKOzDu
	 5laoiHiX08GeND1ThCEXf/OkNlBKcIwZFY5TjFYCj5EHAjsqUq3itXJWBE+Ua/eISOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=lsJQ6zYV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HrkFuB1Q;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA9E606A33B
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 15:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA9E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=lsJQ6zYV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HrkFuB1Q
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 40EC2138044D
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 10:30:09 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:30:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797607799;
	 x=1797611399; bh=VvsLgXHj90bfbfcr4+8cgISZy+L8mtJk87iH4+nNarc=; b=
	lsJQ6zYVGrs7eYblIeOcQHOyoER8r9NnORO6aTzK1t8+dpwHQao+EuL5Gu2k+JjF
	L6gyqCBjaeWrMIXwEbaGj029usAa4DJCtSFv604uwtm+B5slhP1CwW5ktP2F3P3M
	wsHjPzYCAfwWQeDPancPQiUtDUXQu3cACMzPUmnnwf5XuIuKLkObRAFYkAj87Qmi
	6hws+XjyubikqhOMOli0S2OOjz/sqPzzJsionSZv+/OVf9cU1F0s8I/p1RWaqaLS
	NCMgc2Hbys4JQPw+TQ9PhfnsUabligNBno3BopEBsv5aqiT6bKJPSSyVekR0IVo4
	kIk80zUZYsTWJgeQYpwYPw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797607799; x=
	1797611399; bh=VvsLgXHj90bfbfcr4+8cgISZy+L8mtJk87iH4+nNarc=; b=H
	rkFuB1QYCG6GdY/bDYJuvlYE6iDH3iOw0DzMTjAWc8TxkAie2BUhpsKu9w16GRcl
	zIaCUAUaHBtDMQ85zXsH+spgFkcNLe33PJHDVR/XdwrsrqV43W/j1kx/NKYafg+5
	X/SHxgbXjMkVkTJlpWd5vFzFiR6cGzugdWZYwL8ClLDRDqYo2MfsAyLWZNUM4sss
	jCfcI6bMW9wubea2KP8rb4qRMXPq5CIZ6xhpM7HBFpwEu4VB4C1d3I5J3z8L8Ps6
	wkCLxWAxOgRwBA81MS6xRSBzl4M3BItO0L82bc8ibmPbUwjOubF0Y4oKVRGbj6+j
	pgbQ/ac+o6oy3WpF8MkOA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797607799; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXdhdGNoZG9nQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:mDJNM7Hg5cBwQ7aC7lxnq7oaiuHO4LMm7ZhzfQProkhKLdU
	mm6OetP+TvJpx3akp0Hk3QpE+rOcWIUhrw6cO/IPZ7B5/w/eRYxw+VxGjU3GHgKe
	yjEnjc0JgwmNB8E3sI0HELMMQ24lw4Eut6rHT6oKgMD6GOVFlpZak9Is7zsZZjy6
	U87CCdvwVwHr74PDYPDz5reA9yx21haUhvrlxGRHcBhLjtyuiHYI04UTJw95pRvF
	vlR8gb804sf/K+rEuInZF9tcmIJctA3QP03zbUOFKyIu+lgTq5V9mYk1xnAl8Ii1
	cbszMrtqe5euXLKYC8KwwA2SrzjtGN4dyhBHzIw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xnZYlZPKp8ZdPI/0AYx1Gi0W8QPbpPz+yerer+WZQ4I=:MTixj+nY0K86IWbmvgc9bczMhjrdd0X1H+XXIW6/xvg=;
X-ME-Sender: <xms:cVEla-xbUtsv8V7mdwlgy2ij3Y2I7fI_B0_7jjeyCXzt7W2P0nVn_w>
    <xme:cVEla1H_xaEoaHCM8TbZlwpQkbOhw40cTCNJfVwYvTk7q3fOZJPSsTRaFcGt36Mvu
    BiD9K4BhiSgTauhAWrQpr46dYYXus_BAkC0qJEr29gJlo6gYKR3crhq>
X-ME-Proxy-Cause: dmFkZTGB+Yhju5JTzLvOWQ7YUDG2IVoq6VxKZjRsXUdwsfjpUOJS+M6cIwDvIAnlorj+zH
    swUyquntCPch4Qq3VRXO9uIVsQbQN1Wnt/JhQI3oKWNQ1urMLMhU+kv1hadTBI/BocJbyN
    q69sLh7jxtLNMfskSxa8+2zzQYpLxgkW82l1xuaCxLP9C5i8/Gc+sKHgW4WHD7JiU6uZLD
    RtXNYSFDthpcdspfHWERyKM655cG5GFsa4cnR3szuDpiOw8BpXHMxgIAfTXd6we21lqjy2
    JQWqqfhzlDvmX5D0eQo53FCOu+fRainc1BnfcnnaribtiYLhzmd/hCI1zikkUv1PeuFpJz
    oTKQIxJXkkDnF3cuGPU1jgWn4NCAIqRwidOD1DGaF4FwCW4lAxAe6xO6HpeB1NEY45w6Br
    lWqDU/yLq9vf+vOl/dz5tct8ePFwA2T1H0tvo7O/e4pYkT9xf8F/5jswwRsyNGMf01qJKl
    EsJggQZZRqAxnPbQ5D5XvRkWEq2SLKsX8LGKYPWdfrvlBnvIEtzFtvuYpDf90eEGV1hJfn
    8I38J/4OMlhh0ei9kSMilMxu/sM5v3jJ7sSfNbivV4TuWzcCAVPbmnuIUMvw3qj198hWlk
    2G7GPwp3KsMr7jaTQ116PHDTOHR7Q9fQmJfPM4Z3ivWmdNjFHV2grIHDY1mQ
X-ME-Proxy: <xmx:dFEla5XrwRap6rZj8aOKvnz_I9AsqnSwDKVNlhoua0rQ2W3vSuHQbw>
    <xmx:dFEla38WCKF4RtHy3L_GYJKYVX8PD3Y_uVpCxId-_cPqd2EAPUNKgQ>
    <xmx:dFElaxZnJy9TcidQU-A3_myM2IeVdCfQR3i69yXDXUtkdl16n-Tp3A>
    <xmx:dFEla_c-CFeMhyfrIH5QBw1_9NygbtN2UHBjGvdxUeOgI0SdZdkSpw>
    <xmx:d1ElayizRHzHWBxguA6RbMf5frr-RowXYrlPLKtQFYYs0fU_vRFdWyhN>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 40823F8009E; Fri, 18 Dec 2026 10:29:53 -0500 (EST)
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
X-ThreadId: A3NgMVjhvQ2w
Date: Fri, 18 Dec 2026 16:28:59 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-watchdog@vger.kernel.org,
 Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Fabrizio Castro" <fabrizio.castro.jz@renesas.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 "Guenter Roeck" <linux@roeck-us.net>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Wim Van Sebroeck" <wim@linux-watchdog.org>
Message-Id: <fd278aa7-ee1b-441f-b254-2581930e1f03@app.fastmail.com>
In-Reply-To: 
 <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com>
References: 
 <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com>
Subject: Re: [PATCH v9 0/4] watchdog: rzv2h_wdt: Access WDTDCR through CPG/MSSR syscon
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Prabhakar,

On Wed, Nov 11, 2026 at 11:07=E2=80=AFAM Prabhakar <prabhakar.csengg@gma=
il.com> wrote:
> On RZ/T2H and RZ/N2H, the watchdog debug control registers (WDTDCR) are
> located in the CPG/MSSR SYS block rather than the watchdog register sp=
ace.
> This series exposes those registers through the CPG/MSSR syscon and up=
dates
> the watchdog driver and device trees to use that interface.

That part LGTM.

> Normal start and stop operations use the syscon regmap. Since the watc=
hdog
> restart handler runs in atomic context, the series also adds a lockles=
s CPG
> helper for restarting the counter. Existing device trees using the sep=
arate
> WDTDCR register region remain supported.

Probably it is unsurprising that I am not that thrilled about the
helper.  Are you sure you need it? According to the comment at [1],
you can set up your regmap for atomic use (flat or no cache and MMIO
regmap)?

[1] https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/regma=
p.h#L157

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m=
68k.org

In personal conversations with technical people, I call myself a hacker.=
 But
when I'm talking to journalists I just say "programmer" or something lik=
e that.
                                                            -- Linus Tor=
valds
