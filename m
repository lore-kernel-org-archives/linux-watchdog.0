Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042137;
	b=3nK//XG+XbUCH0EJeOhiS7IWoR1nRbu543VdgRjcxPbW4Smbj8AtEy1En0G2Hh6jgfdd
	 ihPrEC73x3uRTHKN3QjNdsv1p6VcJv33V6oJOwzeuP6G6ceORBUWLY4W0AThIdz8sp5Pl
	 /F5PJMu+FG/qbYeNgNdJ38xQ4bFq3/bjVPwOFALbbrJnEiV6Gf5bRRU2iO3aYuK1O4p9q
	 bleiDur0b2ob9riyyXoflgTML/5HoP08bzF3CHlvIdsqH6Q4cLicBHidKYv1zO9l7ABZM
	 qGZt4lOu+pcEvVf4f74PlpWsvsUVEPSrCSGcTd1omGjchiNHWmctRsUcjp+dtfFWxDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o4NrkvrELW0yiz441JQvH/97ecODHReiwHuJCh6bsqg=;
	b=IZd4i0vSjMRhQAFMgZ0g7IMW8+aSOlCy41F1UJAfI4UTxNtI0NhOaQLD65XjlvnYPeil
	 CsS/9eKT3Zn2YOL39P3NYKFxxBhW+S1k4B+RClWFQULPSwMD8nF76rggjUX3P0IJ6g9kI
	 QICPn6DRdJemOX5eITzvU6dJdx68jRu41jO017F+9tszHa3R5ZAszLDgw1Q/z7Ldaazgc
	 kC4J9s2sbnA7+LO+zDezezp8lLas+CZayjo0Zu5wllbCjl2hnC83QevupBVRijN+GfE3v
	 d9sGu0W/sTCc53cKWXsdyHIn6A6b63n+zRXu0n5vcX/+M247pBVJfkVoiLi0clYiQ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1uAAQew;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EC4606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 02:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1uAAQew
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83A371F00936;
	Sat, 12 Dec 2026 02:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797042136;
	bh=o4NrkvrELW0yiz441JQvH/97ecODHReiwHuJCh6bsqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D1uAAQew3cPPrpMKesftEd5sgs2VkIvt6AYAk3m40fKlMTnXU7kJ/Yk8NGmu4Snme
	 vP+ruVNRg5unKWEcV+XS4kTMh6ErR++dwW8xJGwk+RI4mh/8krvowginzTy9WmfqvZ
	 48OOLVbIt1zhKZni/qEXdGF8zMN737R7MBmW9xAE+pj4uXpzYWUZS3ZZ/zH6l9R6uJ
	 wK6CL/XqTbtzjClRLf5sR5l33KrjGJ51g7nqXkquJdfRFMEpxValGYUoKhIIkWgsBU
	 otuZ9EAS1ESM3M/kf31bLVlPHE84m6mOJpsYx/e/0bDcF0BORVtcKkc35p54rcl7Er
	 icDgZznbsyzKw==
Message-ID: <sashiko-outbox-264890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/5] watchdog: booke_wdt: do not reset 4xx boards
 when stopping the watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212020652.777628-2-rosenp@gmail.com>
References: <20261212020652.777628-1-rosenp@gmail.com>
 <20261212020652.777628-2-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 02:22:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: booke_wdt: booke_wdt_stop() omits ping before core
  handoff on 4xx
--

commit 82d02ce62b5a85d9213df911185564acca6342cf
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog

This commit avoids calling __booke_wdt_disable() on 4xx platforms in
booke_wdt_stop(), instead setting WDOG_HW_RUNNING so the watchdog core
keeps pinging the hardware.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 1224d1737e87b..b3e889b6c9590 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c

[ ... ]

> @@ -180,6 +181,17 @@ static int booke_wdt_start(struct watchdog_device *w=
dog)
>
>  static int booke_wdt_stop(struct watchdog_device *wdog)
>  {
> +	/*
> +	 * On 4xx, period 0 is the shortest period (2^21 time base clocks), so
> +	 * the disable sequence resets the board within milliseconds. The
> +	 * watchdog cannot be stopped there once TCR[WRC] is set: keep it
> +	 * running and let the watchdog core ping it.
> +	 */
> +	if (!IS_ENABLED(CONFIG_PPC_E500)) {
> +		set_bit(WDOG_HW_RUNNING, &wdog->status);
> +		return 0;
> +	}

[Severity: Medium]
Should this call booke_wdt_ping(wdog) before returning?

booke_wdt_info.options omits WDIOF_MAGICCLOSE, so a plain close() of
/dev/watchdog calls watchdog_stop() without a prior ping.  watchdog_stop()
then clears WDOG_ACTIVE, so watchdog_next_keepalive() schedules the first
worker ping a full hw_heartbeat_ms / 2 from now, ignoring elapsed time.

If more than half the hardware heartbeat interval has already elapsed, the
watchdog can fire WatchdogException or reset the board before the worker
pings.  Calling booke_wdt_ping(wdog) here clears pending TSR_ENW and
TSR_WIS bits and gives the worker a full window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212020652.7776=
28-1-rosenp@gmail.com?part=3D1
