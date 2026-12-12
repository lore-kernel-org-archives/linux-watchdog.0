Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042123;
	b=qDiynKJEANTeoymZZQQ2m4rn++G20h7fzxOxyXtd3FHvtJ9EUxz/hNY3uGyidVDgqmJN
	 XJJlBJU3CtgPoEmsiF6q4veGvVMDzYo7jwdNsf08sOvPoXF1dSut/a6WzlUyRfv4WfntJ
	 IJ7iB+PKgH8kkw8OCR1LpmkUf2yjB096ZJ7r8z9yedj0mxBW3AKII+e5NMKmpd16PudYa
	 xgTeLPr1yTDufNw4xMtmf065nucLBbskUPTy8lQWUsKL1CJl2DCrsRHomgVzzin4eWaj5
	 8NhHLEsQj70oiMgp4YWJBxmCyraS5vzyutVWnOoBbzL3RPZyeP4MaIZliC2SK8pFxEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042123;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XmNjWHrycM+SEa+HtfTejAPoLsXGFLTKXYUuhekBEhQ=;
	b=YDv6uIvI43wbnSTFSBJU7CnthrNlxUQ0UHMPm+2p4jSv6ReSXfzZkten1vmjVKFe+uOG
	 PxGSlhEOzs50jD7ZZWMrK607Fsjsf4QQK2hUPqU7HnrHx7xCK67OFdz/hXjOmbDQ9aLpd
	 VEB9WkmnqBmQXoj16dQ2HD6ZSkt3o7HFQEUi62tVrkBGn468CYaebbXwowhobHwPGfD7z
	 1zy5qt/069LQ3juVmhYObNWzCD4L8N9J+isH2qIoVdJPF/CVORFCMGey5N/nmFGa+eSDc
	 AwBTSNH0Z1on04PsIPnziM34Q5HuCZVd6exVF5ocPVxXT9ILR9C8Ig/skl8EwQWYF6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ol1b3BBH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF37D606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 02:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ol1b3BBH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848B61F00936;
	Sat, 12 Dec 2026 02:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797042122;
	bh=XmNjWHrycM+SEa+HtfTejAPoLsXGFLTKXYUuhekBEhQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ol1b3BBHNpxs/kiacni1HGOa5BhyIPpBPjJXQ3h2ZwShIbbfLNDcj3wqGxJUHvcuf
	 FQauTtJRb3U4CT2YdBYrQV0TcbxR//CDvqeInBVp7W+tNRa4KvFon+uPOopqjxpND1
	 Ycg9dFCYqnpKSPOQNOllauH1z4MBRDEqoqBWUY69lB20SFz1LuTh4INz/d0o3WG39N
	 ooeBIwxXKl5Uhmjp0PWdiQ5G5dXjZM6FBoMW58L0nius4RTnp9TQMY5yuCZ1sMs+2B
	 lNTXzv722TjDxCIhtIVjHgcRvdh9prSGXgZIZMi1Es7T4r/+aoQrafsDOqKwdcvArz
	 68IYrpupXHdNw==
Message-ID: <sashiko-outbox-264889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 4/5] watchdog: booke_wdt: use seconds for the timeout
 on 4xx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212020652.777628-5-rosenp@gmail.com>
References: <20261212020652.777628-1-rosenp@gmail.com>
 <20261212020652.777628-5-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 02:22:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] watchdog: booke_wdt: MAX_HW_HEARTBEAT_MS triggers spurious
  WatchdogException
- [Medium] watchdog: booke_wdt: booke_wdt_set_timeout() misreports 4xx
  hardware timeout
--

commit 6ae60a25ce0054ff3ca72af349f86ca7460d90f1
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: use seconds for the timeout on 4xx

This commit converts 4xx watchdog timeouts between seconds and TCR[WP]
periods using the time base frequency, sets max_hw_heartbeat_ms so the
watchdog core handles longer timeouts, and validates booke_wdt_period.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 1594aca4e13e0..7e2aba4d09459 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c

[ ... ]

> +/* Minimum time from a ping to the reset */
> +static unsigned int period_to_ms(unsigned int period)
> +{
> +	return div_u64(2000ULL << (21 + 4 * period), ppc_tb_freq);
> +}
> +
>  static unsigned long long period_to_sec(unsigned int period)
>  {
> -	return period;
> +	return period_to_ms(period) / 1000;
>  }
> =20
> +/* Shortest period that does not reset the board before secs */
>  static unsigned int sec_to_period(unsigned int secs)
>  {
> -	return secs;
> +	unsigned int period;
> +
> +	for (period =3D 0; period < MAX_WDT_PERIOD; period++)
> +		if (period_to_ms(period) >=3D secs * 1000)
> +			break;
> +
> +	return period;
>  }
> =20
> -#define MAX_WDT_TIMEOUT		3	/* from Kconfig */
> +/* Longer timeouts are handled by the watchdog core */
> +#define MAX_WDT_TIMEOUT		0
> +#define MAX_HW_HEARTBEAT_MS	period_to_ms(MAX_WDT_PERIOD)

[Severity: Medium]
Can setting MAX_HW_HEARTBEAT_MS to period_to_ms(MAX_WDT_PERIOD) trigger
spurious WatchdogException interrupts?

__booke_wdt_enable() enables TCR_WIE, so the second watchdog event after
a ping sets TSR[WIS] and raises WatchdogException() as early as one period
P after the last ping, whereas period_to_ms() returns floor(2 * P).

When the watchdog core feeds a timeout at or above max_hw_heartbeat_ms,
watchdog_next_keepalive() pings every max_hw_heartbeat_ms / 2 =3D floor(P)
(10737 ms on an 800 MHz APM82181 vs a 10737.418 ms period).  Normal
wakeup, lock, or IPI latency pushes consecutive pings past P, causing
WatchdogException() to print a KERN_EMERG message and clear TCR_WIE,
disabling the pre-reset warning interrupt for subsequent real hangs.

Capping max_hw_heartbeat_ms to one period P (so the worker pings at P / 2)
or not setting TCR_WIE would keep normal keepalive pings below TSR[WIS].

[ ... ]

>  	booke_wdt_set_timeout(&booke_wdt_dev,
> -			      period_to_sec(booke_wdt_period));
> +			      max(period_to_sec(booke_wdt_period), 1ULL));
>  	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
>  	booke_wdt_dev.max_timeout =3D MAX_WDT_TIMEOUT;
> +	booke_wdt_dev.max_hw_heartbeat_ms =3D MAX_HW_HEARTBEAT_MS;

[Severity: Medium]
Should booke_wdt_set_timeout() set wdt_dev->timeout to the achieved
hardware timeout when the requested timeout is within max_hw_heartbeat_ms?

booke_wdt_set_timeout() stores the raw requested timeout, which
WDIOC_SETTIMEOUT, WDIOC_GETTIMEOUT, and sysfs report to userspace.
Because 4xx TCR[WP] periods are spaced by 16x, asking for 2 seconds on an
800 MHz board selects period 3 (21 to 32 s) while reporting 2 s.

Per Documentation/watchdog/watchdog-kernel-api.rst, drivers using
max_hw_heartbeat_ms are expected to set wdt_dev->timeout to the achieved
hardware timeout unless the request exceeds max_hw_heartbeat_ms.

If booke_wdt_set_timeout() checks max_hw_heartbeat_ms, booke_wdt_init()
also needs to initialize booke_wdt_dev.max_hw_heartbeat_ms before calling
booke_wdt_set_timeout().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212020652.7776=
28-1-rosenp@gmail.com?part=3D4
