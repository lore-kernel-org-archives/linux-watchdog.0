Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051735;
	b=qR11XPEw8p0iEPagN8hBkG3aVekLGLTrdHjsvIIJuGrdmtP1U70ppBYl4jFFLB/Ahyi1
	 G5IWxsvbwV8eO8RS23d36K1X97MfIVIONSq24diYqhWhecKTYbbZ7skC1/D39w3oPaKTn
	 qu/jHAVz2kDYf7aag4LnyjRQaq1k/4cznd71KMwW+YA3Ctr68p8nEt7X4Ni7ug8/wBLz/
	 p2S+Z1ILsI2dc8wvUX/MvAfcBGrQDJK0BVuqZn7KrEeDF1JcUyQXgJEa9v0OBqJpq1UCM
	 dJ78T4DtlK4f5oCHE7cs5s4HpfRWL6btQITtgEpW3qNG//65E+YmHOSSmbm6OEBNvAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6UIzjt/RVL14CvWZZZkS6gAGMFhOPBbmiMJTMaRz4F8=;
	b=3NQKTB+974q54XaBvAx/ULBgwZr2J/LtEIG9wG0soTWPAAK6sQqQ9LKPEfqj+LraxVg+
	 cw72ryu8+IYFUCzkfZ+9YDmN4ONNu3A2pmz8SEzBgDM9yKX5pn/yjv0BgEv2dLdJLX88m
	 6JItsP2+CRuEB3aLDzCodd/oWkMo0bYxos+Ujkt/I14Z0xGvK8DFN03+RKi+8yVtolBnZ
	 xEQ7w7jcOP27DPwoN13PQ97bPinjQLfVMTruvfvIq/LsZ3ZzCRvChH3SmP944jvYwmhrq
	 kqvH9+8aJ0BV+jLO3hQFh2knvoJ48ctuLsDNGyZfJ2QSk5O0Gsi2/6n+V2ypHZ/wkPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCa7OSeh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A44606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 05:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCa7OSeh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44B251F00936;
	Sat, 12 Dec 2026 05:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797051735;
	bh=6UIzjt/RVL14CvWZZZkS6gAGMFhOPBbmiMJTMaRz4F8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nCa7OSehg1O+4oR6T070fnFLjM4gYXlSliVTe8+ddSUFU9uDH2MZ77YmjvzmEGFZG
	 7CU594/C7SSJAdDC6EXln3mAQY5sSlEXDn0VuR6YfGsQVYpbSiZZIEkGqNU0MMIP7l
	 aOtayqtBbsk/ZfGOERFw75mu7LlKaa66mLDrRAkcM7nRD/dWSPu5wn4VAEhADufrm5
	 szx9u0rd4lfjgKeLxKajRBPKCNbk5xyrmqB5DdJBrv4Jva8ofununuPTOj6I48QX+U
	 Ml/bwMq6pYZOQdFLttK+UjTV9AZnng0WA7wfifVh3LrZR/+yvc9gisfgfYwuG+1Bc6
	 td63eFQ0XWcrQ==
Message-ID: <sashiko-outbox-265046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] watchdog: booke_wdt: use seconds for the timeout
 on 4xx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212044430.1401390-4-rosenp@gmail.com>
References: <20261212044430.1401390-1-rosenp@gmail.com>
 <20261212044430.1401390-4-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:02:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: booke_wdt: 1.5-period timeout in period_to_ms()
  triggers NMI early
--

commit 445b303452948610d4cfea5d0b0568b30e6acc76
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: use seconds for the timeout on 4xx

This commit converts 4xx watchdog timeouts between seconds and TCR[WP]
periods using ppc_tb_freq, sets max_hw_heartbeat_ms so the watchdog core
can handle longer timeouts, and validates booke_wdt_period.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index d4841c6a91626..a9cc7d1edc9d9 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c

[ ... ]

> @@ -87,21 +88,53 @@ static unsigned int sec_to_period(unsigned int secs)
>  	return 0;
>  }
> =20
> +#define MIN_WDT_PERIOD		1
> +#define MAX_WDT_PERIOD		63
>  #define MAX_WDT_TIMEOUT		period_to_sec(1)
> +#define MAX_HW_HEARTBEAT_MS	0
> =20
>  #else /* CONFIG_PPC_E500 */
> =20
> +/*
> + * TCR[WP] selects time base bit 2^(21 + 4 * WP), so the watchdog period=
 is
> + * 2^21, 2^25, 2^29 or 2^33 time base clocks. The first watchdog event a=
fter
> + * a ping comes up to one period later and only sets TSR[ENW], the secon=
d one
> + * sets TSR[WIS] and raises the watchdog exception, and the third one re=
sets
> + * the board. The exception thus comes one to two periods after the last
> + * ping, and the reset two to three periods.
> + *
> + * Use 1.5 periods as the hardware timeout: the board does not reset bef=
ore
> + * it, and the watchdog core, which pings every half timeout, pings befo=
re
> + * the exception.
> + */
> +#define MIN_WDT_PERIOD		0
> +#define MAX_WDT_PERIOD		3
> +
> +static unsigned int period_to_ms(unsigned int period)
> +{
> +	return div_u64(1500ULL << (21 + 4 * period), ppc_tb_freq);
> +}

[Severity: Medium]
Can using 1.5 periods in period_to_ms() trigger WatchdogException() before
the reported timeout expires?

When the timeout fits within max_hw_heartbeat_ms (e.g. 16 seconds on an
800 MHz time base, where one period is 10.7 seconds),
watchdog_need_worker() disables the core worker, so a valid userspace ping
between 1.0 and 1.5 periods raises WatchdogException().

WatchdogException() in arch/powerpc/kernel/traps.c logs KERN_EMERG from
NMI context and clears TCR[WIE].

Neither __booke_wdt_ping() nor __booke_wdt_set() restores TCR[WIE].  Since
booke_wdt_stop() leaves WDOG_HW_RUNNING set on 4xx, reopening the device
calls __watchdog_ping() instead of booke_wdt_start(), leaving TCR[WIE]
disabled until reboot so later hangs go unreported before hardware reset.

Using 1.0 period as the hardware timeout avoids firing the exception on
timely pings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212044430.1401=
390-1-rosenp@gmail.com?part=3D3
