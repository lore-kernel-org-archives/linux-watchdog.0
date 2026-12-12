Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112799;
	b=QgY1gWsNFtKRt4G7o4QmL2R2tOZNXN8Z12pWcFjLAiTyq7K8wsiFyp8O1bDxNeaHu7VY
	 WzqCNm6RT+/JlDR9Mtaiovlrs7/hde/w9+seS7IOuwNjKEmF5tfmy7oEdmXrMIlAs+RbJ
	 OqMcZQB5tZpss1voD0v053nrnJCTJIu3gB4vd/rXJrlxdTaEXWK24g8LKVumLt0kuPACe
	 4Z79tg73XoVOGaK5q4KWMGEGsRMXZxwHC4kPxUCy3O6fmIWVIgxfQESgpnbOGEEk98YnH
	 3svinXa4xEbbR907ZTG1Gy1n/1AdQV3ZfzO/PsJ92uj9iSGI11qJLvzLRgjYwpJdaJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cf3yDPvMHPB9muBE3DVzJFhT60rAQg6Jca3HZqW+f9c=;
	b=II9S0eSiC/bSK41u9QTy2Swxoba3dBAElPNosnknPkHtoN5/SAPg2aqkn7Z9bKIzk8w2
	 xtBLhjVgwtN0paMLmMZdOtqzd7OggibhcKKX4dYeIBm8AhtTGnxrGD202yN5JjxhvtbJ4
	 4seBoDvZk9VRcgvLoK0MlSsrjYc+gVlLtUFPee+GpO9nDIUotnqRKHbr+5OMZwnjaIk+L
	 h1IroxBmpuOYD8aYuVFSO1yaYgZyYmM046r3cCPtwjVAQwZ0Znv1/YxeLq3LuRT2RxxZj
	 sr+kGVfklW45eAjjeLD3svhhVN5D99Gfj/QB2Z9BlRnlEbcNzHJUR3cy8wnreteoAmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzTktUIh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3C3606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 21:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzTktUIh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5BE11F00936;
	Sat, 12 Dec 2026 21:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797112798;
	bh=cf3yDPvMHPB9muBE3DVzJFhT60rAQg6Jca3HZqW+f9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MzTktUIhaqJt21SUqHAZWca7xGgCuSx7EbiaUilHy7Hkt1orWiqnaBixLr6O+B4Ab
	 VqclymJAzBtRtrUPkH9eQ2dSv6RlQvxhNzq5jvgB6EmLhkhj5U2QhRCah63KQnDz+r
	 zbNtoHR3vS6ZYVa2s0pilEv6CXHh879aoO4Tv1QLD4HCOJqSOjHQlqzxzqMsqnkWM9
	 QiivdM/xx2trp0JGSsKCB0qvcNyoSL1aFBcGqGH7xFb/YmakfoKvERBhJbqaafsUPT
	 ee8Hh1Gxjp2BBtHNEE6QmW+N7aiqF6u8ZO0S9CRQt35TvjCEikbjX6Bb8oCtdxxJDM
	 Z3RFFily6/D9w==
Message-ID: <sashiko-outbox-266062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/5] watchdog: booke_wdt: report resets forced by the
 watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212215204.66788-3-rosenp@gmail.com>
References: <20261212215204.66788-1-rosenp@gmail.com>
 <20261212215204.66788-3-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 21:59:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] watchdog: booke_wdt: data race on stack bool reset in
  __booke_wdt_clear_reset()
- [Low] watchdog: booke_wdt: booke_wdt_init() misses offline or onlining
  CPUs
--

commit 05025b1352e3dbdd7b151f5a4be889c191feade5
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: report resets forced by the watchdog

This commit checks and clears TSR[WRS] on every CPU during booke_wdt_init()
on non-64-bit Book3E systems so the driver reports watchdog-forced resets
via WDIOF_CARDRESET in bootstatus.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 993e811ff9d25..1c8861ebfc09b 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c
> @@ -235,6 +235,21 @@ static struct watchdog_device booke_wdt_dev =3D {
>  	.min_timeout =3D 1,
>  };
> =20
> +/*
> + * TSR[WRS] reports a reset forced by the watchdog. It is only cleared by
> + * software, so clear it to not report the same reset again after the ne=
xt
> + * reboot.
> + */
> +static void __booke_wdt_clear_reset(void *data)
> +{
> +	bool *reset =3D data;
> +
> +	if (mfspr(SPRN_TSR) & TSR_WRS(3)) {
> +		mtspr(SPRN_TSR, TSR_WRS(3));
> +		*reset =3D true;
> +	}
> +}

[Severity: Low]
Can concurrent calls to __booke_wdt_clear_reset() race on *reset?

on_each_cpu() runs this callback in parallel across online CPUs, so
multiple CPUs with TSR[WRS] set perform unmarked plain stores to reset.
Concurrent plain writes are a data race even with the same value and
trigger KCSAN under CONFIG_KCSAN_STRICT.

Using WRITE_ONCE(*reset, true) avoids the race.

[ ... ]

> @@ -246,6 +261,20 @@ static int __init booke_wdt_init(void)
> =20
>  	pr_info("powerpc book-e watchdog driver loaded\n");
>  	booke_wdt_info.firmware_version =3D cur_cpu_spec->pvr_value;
> +
> +	/*
> +	 * 64-bit Book3E clears TSR, and with it TSR[WRS], early during boot.
> +	 * TSR is per CPU, so check all of them.
> +	 */
> +	if (!IS_ENABLED(CONFIG_PPC_BOOK3E_64)) {
> +		bool reset =3D false;
> +
> +		booke_wdt_info.options |=3D WDIOF_CARDRESET;
> +		on_each_cpu(__booke_wdt_clear_reset, &reset, 1);
> +		if (reset)
> +			booke_wdt_dev.bootstatus =3D WDIOF_CARDRESET;
> +	}

[Severity: Low]
Does on_each_cpu() miss offline CPUs or CPUs coming online concurrently?

on_each_cpu() only runs on currently online CPUs and does not protect
against concurrent CPU bringup:

CPU0                                  CPU1
booke_wdt_init()
  on_each_cpu(...)
                                      start_cpu_decrementer()
                                        mtspr(SPRN_TSR, ...)
                                        <-- TSR[WRS] left set

On 32-bit Book-E/47x, start_cpu_decrementer() only clears TSR_ENW,
TSR_WIS, TSR_DIS, and TSR_FIS, leaving TSR[WRS] intact.  A secondary
CPU that is offline during booke_wdt_init() or comes online concurrently
never has its TSR[WRS] checked or cleared.

If only that CPU recorded the watchdog reset, bootstatus misses
WDIOF_CARDRESET, and the stale TSR[WRS] can later produce a false
WDIOF_CARDRESET after a normal reboot once that CPU is online.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212215204.6678=
8-1-rosenp@gmail.com?part=3D2
