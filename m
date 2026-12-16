Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427719;
	b=iALuR/r5Pu0RVfrmLXREMu3qMi5pn9NnnZNVTeL2CcDwNgSQAz5T91He+PSfHAw5fUFT
	 M+3wdoFBOao1eAVWSCV/RNSQMNrZ2rdXpe07EA0ike0B78CiQhB2ApTTrULABypFMA4eo
	 2Tsw8yw/XlZZai0vg0OUJrNTv39BdkCjKFokkpMJlI5RZnnyOgiQTO5ktwNCiaF2Ec7Rv
	 fa+N4I04qJz/Veqe1/2Q7SvnUPrH7rgDqHh9/JtPOYlfx13ZqUdXvvdeOzun9OHZ7VwOH
	 iX9kizEnfdjI5dQYC6ZmDCiSxf94t8OYEAc+OsRAflKTaY2PXlI2AOgHbvPtabThH/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427719;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=defZy8EtXz5tZO3dC7s08TBmpbh4BaKN7zpycuD36Vc=;
	b=IL9QQTXk52S7U9A1elRucHJG16IU4cn5jUlgmVyJwc5jxvQvEAddGKKMErKatyRXga8l
	 3iJHBpo/xT2RFgyw4oq0R0ZMbGQ15WyqujyIBumU9cANiXC7c7uAW93rRctfU9JfKrBkf
	 zwsdZc7iqTsVIFhJTkpcrEJerzdiuDyUwCMPWfxXOppxGWbxyo6qf4HPn8SSZlM4i1tCW
	 tg5EWHxUGK1ocqUsYE59EV93FwCsJoeCJI0WTMGeWh5lJfh1vmX8sL9mcCFMQR8q1GIF7
	 8jNU/V4dETeQzwlxlpFImv0UIG1t13O9SPL9xeTx9h5X3amub0sDeLW1VBAfLtmx+hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=GXj4CV1U;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fCurVgfU;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FF5606A320
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 13:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4FF5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=GXj4CV1U;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fCurVgfU
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 1272E1380316
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 08:28:37 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 08:28:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797427714;
	 x=1797431314; bh=defZy8EtXz5tZO3dC7s08TBmpbh4BaKN7zpycuD36Vc=; b=
	GXj4CV1Uy1lo9Jn3w9f0efitTo26h3Rc/v8TBKpTLUCUHDGUWc1Z0jlt/UGxkRd8
	vbNHlkuBCTX5wgpjBrAPNxybZ7l1qvGsouLa7uxN5hedI5ESY+ly6dz1njH/lz4K
	dCGnfWc+rm1xym2Yqt1eEBpNJSEdJ7U4YPkP+H8vyGwoTSBeuKg9yIpLgUgDBBJL
	6CV5GLXEmAu9YsR0OgWC0OImWt98mdTL900wRbtntMmZpJFdWqu1GVDinYjQPzQb
	VnUi3cL2/FECsiaoWAj8zCuUDl6iKXvCSp/79dEre3n6+eEquvGhaYt/ajngZLjm
	3HxnCglaUXvIJG65kAPEoA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797427714; x=
	1797431314; bh=defZy8EtXz5tZO3dC7s08TBmpbh4BaKN7zpycuD36Vc=; b=f
	CurVgfUF450uOaZzIxBnUb2lQnl9qDbYKDJZUIzIXmzAw1C6l2Ty8fit6Ef3dOu2
	uk1cWBMcZquAKttqNs+OCHN20TDpU461IbooZl/kWcp0hq5NjxIpfn+fjFv4uAkY
	E8QWeiexB1F2apxHDTYOMju9BxOAo4KSoihv43BplduEsvsfeGZgcZncCSKITL1X
	XFRKKP4bV9t3QMk1Q6uOB0bNJTaM6To7nT/vvayVe2CQnGS3D+xIxU8c0Om0qoRu
	vOgvsgQJ1WXlcbMlW9TLDap5clRQSQsEE05ji29aRcrHUFJ+LW/p5CcvJTf/BQ+w
	vfMbs+HBMhrqLC3RTNM2A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797427714; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXdhdGNoZG9nQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:WkEPNsAt8/xRoy8GCJQgSyCWeanLrQKvRg4cu+JreaUNGc5
	Hpcfv22wV6/mpSsLRAGvAcyerIr1CPkEFiovDwDpqMqHlGGaSFXPJD6TwlFg4HBA
	glZmI4LMODVl8FWtbSCo/q+imL0KASJ7EuZKtpI8PJ4oTFoZRSCxdlaYrzD8IAm1
	49I02RhioK4BkVjhBZrm4Tu0ApgrFFjDlSlWzEQ4RLk53H8mehF1V2+xJvwM/U7w
	r0pZcPGMHRI3UG8kvOtYkCBkC7wG69hZCbGT6Yuwf0C8HEDVzOsOmjzkaztIxqHq
	OyIxjopmSJKyKX0fISr4HK2+FWNHKqaUAIXvgpw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JkO4hu0tPMKFMTWI4th63xJ+5AP65uk/mCR7m+/6/TM=:s+YQaLoxhJfi8IZbX5a7xDoGH7u/p2jQm4IzKHkZKKw=;
X-ME-Sender: <xms:AJIia7WSU9VhIkOjq6K0LHAv1xnBlG8v9fZw-A35cFq7gJfxBHv7IQ>
    <xme:AJIia-bozvoiTrWzSKJEWtgboobAAu_CHsc-uMIRiXIviG3fh8SactJ5ydBc_oe4A
    CubWbrhumj4TEMfbTNWIItbwnT1W48HLGsC2jWdEnuZ3K_yUKC02khq>
X-ME-Proxy-Cause: dmFkZTFTrFtHUw+FJCP8sVaBl0lwfqkUJwOTO6T6yKC021tAyeSxwGZZdeVWXJENLilx21
    VgrJiYGZhzx3BdL1TJvKUCEyk4Qfj0jJiYbqgvBOLmyL/dBBfccqlR+3KcVmGRTTpu/lK7
    MaChTQahLZYNI8wTEA3Wu2/tNcUb3p31jz3R5tPDqVtqd6oz+dK48HCzs/BKDhfrmR2Pbr
    YxPMDmdRaVHb5dCd4kwPrnKNfK4mkMZFd5lTT5dvawaf+Bb/Sj0Y8eHbTd0fXaH2wUHzqY
    hFUIV+hmBYZh7GP3DBSEEPPOpQFX2Tp1FnNmYrfgr6PvOQKS4bpiebh9OwC7K+fjTWOeL9
    9RlaHzfI+baTSVf0aScYo1d7OEjoeUajHg0bDOHbfeRBN/WlyMc5b52Kq1lfk809R+JVjB
    gZr7grc0ptQvgwiJjVnjYoRI99k7tvYxFKlfR70ZOCPd4FNLmOndXPHFMBXKdqntIZoSSi
    tvmehfseiok0fhPmiJfS//+YLnZW5JeTOhhjekHZth3iX0dvTpH0BYnGe2jF5qMGewxoLC
    OQOW9lG5Hu6dc34uN94Jon8rx4Gff9t5AgbOH5k1y2biBbivs9JWmJcbCkQ8iixgZgHQuf
    OgksXVs60ODxurf+BKY296YJB5Cl/NSKkGJsdMw0n8V90VfBvhSLtMok/rJQ
X-ME-Proxy: <xmx:AZIia72q9Q4ZLmhP90qfhDjEI_MI3_eQCQ-jQSiWO8kxmO8GbD13tQ>
    <xmx:AZIia1Cfa_FO7EHp3phFhIl8fj4uBupPJHX_gaBEKVj4vvSiJklkNg>
    <xmx:AZIia64rvcdL5NwG5YoE1da-5hBkkv_VEad4JKh31oXgTGFGK89wNQ>
    <xmx:AZIia2Lx_yf3AR2gm_dgUrwvQHxEqUwgLgVdc2Dy56UFEpe3qEQzlg>
    <xmx:ApIia83fcmrsWUSw_-pVkTvZ2sNeqm57NEilSvOgZwzdCaW1GvrA8QSc>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 1EB32F8009C; Wed, 16 Dec 2026 08:28:32 -0500 (EST)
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
X-ThreadId: AXDcpdTIXMG-
Date: Wed, 16 Dec 2026 14:28:11 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 linux-renesas-soc@vger.kernel.org
Cc: "Wim Van Sebroeck" <wim@linux-watchdog.org>,
 "Guenter Roeck" <linux@roeck-us.net>, "Magnus Damm" <magnus.damm@gmail.com>,
 linux-watchdog@vger.kernel.org
Message-Id: <d2428c5f-5958-4986-9f41-0f6c03f13175@app.fastmail.com>
In-Reply-To: <20261216113109.5510-6-wsa+renesas@sang-engineering.com>
References: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
 <20261216113109.5510-6-wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH 2/2] watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Wolfram,

On Wed, Dec 16, 2026, at 12:31, Wolfram Sang wrote:
> These SoC utilize only one interrupt. Adapt the driver for that.
>
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

> --- a/drivers/watchdog/renesas_wwdt.c
> +++ b/drivers/watchdog/renesas_wwdt.c
> @@ -77,7 +78,7 @@ static int wwdt_probe(struct platform_device *pdev)
>  	struct clk *clk;
>  	unsigned long rate;
>  	unsigned int interval, window_size;
> -	int ret;
> +	int num_irqs, ret;

Nit: I wouldn't have bothered adding num_irqs here...

>  	u8 val;
> 
>  	priv = devm_kzalloc_obj(dev, *priv);

> -	if (val & WDTA0WIE) {
> -		ret = platform_get_irq_byname(pdev, "pretimeout");
> +	num_irqs = of_irq_count(dev->of_node);
> +
> +	if (num_irqs > 1 && !(val & WDTA0ERM)) {

... and would have just stuck of_irq_count() in the if-condition.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
