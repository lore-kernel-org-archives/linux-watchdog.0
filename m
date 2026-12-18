Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628067;
	b=PxwxpC7Vj3NwMzODH99boW1I4DiaZfnG/qq/PAAN7yXDFC6B/AxPjob8HjW0ODLP29iH
	 0/M3b8To1v7cmih5e2DGDQE6+2X0QDknWoNV0KXtiJmmpoTzoHHwhMLlPGc8Up6nimtAQ
	 s9OI0U5QhciIiW1lVnyAmmBhWYF8cjjAgzYifRoWBjBYN9NXWNiw2/LMo46TuhqMdtv/L
	 0gtl1yDrMJUkbOT/op8GglDskVXzrLOEzL6b0InAkViqEZ4hBWAj6LlEbQjYKPfeK90Pi
	 2sA+XsHfdFfulo3Y8nvZDIxkR2dbgPz8griIgm0toMAwdTRDbrrTTiHU8Yihs1AWanw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4+Lou1Hg3JKgrd4DgYrqnY+wJTn2HeU/NMUn4m5gNHg=;
	b=H2x1nrN5RZ2fj1GXSy6ICptHyl93R1kbaWzitkhzfefvrkzCnHGNjQ6VyEe7ETquJTEV
	 8hQCjpOdwNY3N500Z2eXJIMqe+CCyPxkbK0U8qDaxl3LoTf60avqb4edwQ7Kdnbx1nscz
	 iOehWPgzoVcjDVFrrVJpKiz8y+wTtX9r2FVJ1UaI70sbzEuxn5ExITu5oxiD3neDcJ70d
	 YdBRv1FwM4Gb618wZ9H78z0hEJga37G3NUYsvobypdsu+udbMze0lIWVUiozWJakBzGkv
	 HgzChQthUyHuuNbwnKjBKyBhDIu55Ha7Vgsv/lwolQoeDlSFztSHvsWbZ5i2MvS72Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5dOdbVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBE3606A32E
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 21:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5dOdbVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2717D1F000D9;
	Fri, 18 Dec 2026 21:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797628067;
	bh=4+Lou1Hg3JKgrd4DgYrqnY+wJTn2HeU/NMUn4m5gNHg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T5dOdbVrZZl+Bk6kvbvLfhrVFDMT7v6AVuFkmsQDiFG6F/5X60NBp/BOTJZvusOjr
	 gmK0I7os/QKCPRUvzy/70NjM1CZ6cVUz2DjoYB4ortUfPFKKrocTeOIQA10Ter2tfw
	 t03LthTDh0yuM5bYQza82ANpjUGLbt+lmj/FxyaVCsFEPgO1rMDboL+bb7SGEsDh8q
	 UxJk8ZksUObBhk2g0rBWrYlodgHj/CG3OTF4Bc4en3HIu3S5waeTl11ucYvmelsWwx
	 fvw3LvUm1NSnD9Cwvsh2EKo26Orer0jmIftAKTHQhdIfr4RrwhVcXUr4/39Xt0rQo/
	 qDCoK7Vzjw6NQ==
Message-ID: <sashiko-outbox-278675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] watchdog: sbsa_gwdt: Default to the two stages mode
 on MediaTek
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Cemin" <dcemin@nvidia.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261218205806.1983388-2-dcemin@nvidia.com>
References: <20261218205806.1983388-1-dcemin@nvidia.com>
 <20261218205806.1983388-2-dcemin@nvidia.com>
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
Date: Fri, 18 Dec 2026 21:07:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] watchdog: sbsa_gwdt: global action mutation breaks
  multi-device and reprobe
- [Medium] watchdog: sbsa_gwdt: data race on global action across probes
  and callbacks
- [Low] watchdog: sbsa_gwdt: watchdog-parameters.rst still documents
  action default=3D0
--

commit 373a1c1dc9d285ace1c790d49444285162f0f868
Author: David Cemin <dcemin@nvidia.com>

watchdog: sbsa_gwdt: Default to the two stages mode on MediaTek

This commit changes the default value of the action module parameter from
single stage mode to two stages mode on MediaTek implementations of the
SBSA Generic Watchdog, determined from W_IIDR during probe.

> diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
> index b91f4c3727831..10aaec2b9f40e 100644
> --- a/drivers/watchdog/sbsa_gwdt.c
> +++ b/drivers/watchdog/sbsa_gwdt.c
> @@ -114,12 +114,13 @@ MODULE_PARM_DESC(timeout,
>   * action refers to action taken when watchdog gets WS0
>   * 0 =3D skip
>   * 1 =3D panic
> - * defaults to skip (0)
> + * defaults to skip (0), except on the MediaTek implementation, where the
> + * firmware expects the two stages mode, see sbsa_gwdt_default_action().
>   */
> -static int action;
> +static int action =3D -1;
>  module_param(action, int, 0);
>  MODULE_PARM_DESC(action, "after watchdog gets WS0 interrupt, do: "
> -		 "0 =3D skip(*)  1 =3D panic");
> +		 "0 =3D skip  1 =3D panic (default: 1 on MediaTek, 0 otherwise)");

[Severity: Low]
Should Documentation/watchdog/watchdog-parameters.rst also be updated?
Its sbsa_gwdt section still documents action as "(default=3D0)".

[ ... ]

> @@ -349,6 +362,11 @@ static int sbsa_gwdt_probe(struct platform_device *p=
dev)
>  	if (status & SBSA_GWDT_WCS_EN)
>  		set_bit(WDOG_HW_RUNNING, &wdd->status);
> =20
> +	/* The mode decides about the WS0 interrupt, so settle the default firs=
t */
> +	iidr =3D readl(cf_base + SBSA_GWDT_W_IIDR);
> +	if (action < 0)
> +		action =3D sbsa_gwdt_default_action(iidr);
> +
>  	if (action) {
>  		irq =3D platform_get_irq(pdev, 0);
>  		if (irq < 0) {

[Severity: Medium]
Does overwriting the module-global action variable in sbsa_gwdt_probe()
break multi-device systems and reprobing?

ACPI GTDT (gtdt_import_sbsa_gwdt()) can register multiple sbsa-gwdt
devices without an IRQ on GSI failure.  If a second device sets action =3D =
0,
later sbsa_gwdt_set_timeout() calls on an active two-stage device halve
WOR while its WS0 panic IRQ stays armed, panicking at half timeout.

Subsequent devices also skip sbsa_gwdt_default_action() once -1 is
overwritten, and a failed probe or unbind/rebind after IRQ fallback never
retries two-stage mode.  Storing the resolved mode in struct sbsa_gwdt
while leaving the module parameter immutable avoids all of these.

[Severity: Medium]
Can concurrent sbsa_gwdt_probe() calls race on the unlocked global action
variable?

Platform device probing only holds per-device device_lock(dev), so async
probing or concurrent sysfs binds can execute sbsa_gwdt_probe() on two
devices at the same time:

CPU0 (dev0)                       CPU1 (dev1)
sbsa_gwdt_probe()                 sbsa_gwdt_probe()
  if (action < 0) /* true */        if (action < 0) /* true */
                                      action =3D 1
                                    platform_get_irq() /* fails */
                                    action =3D 0
    action =3D 1
                                    if (!action) /* false */
                                    sbsa_gwdt_get_version()
                                      need_ws0_race_workaround =3D false
                                    sbsa_gwdt_set_timeout()  <-- data race

CPU1 then skips the single-stage fallback and programs two-stage WOR with
no WS0 IRQ registered.  sbsa_gwdt_set_timeout() and
sbsa_gwdt_get_timeleft() on an active device also read global action under
only wd_data->lock, racing with IRQ fallback in another device's probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218205806.1983=
388-1-dcemin@nvidia.com?part=3D1
