Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069778;
	b=fNqShVt/kfKUwyghL+nYBXUMB0+JsUiR4EgAG3qyRdZalTdwvGZ0gsazl0K03USGnMzV
	 XavSTWDBmkW6jBhIfxZocVH4ZKE8Qi56xV1bhDFvpUPGU58UyU+1B3o2eB/9SPrwLb1OD
	 3AtlDJ6xWfPeRbhpHtW6uXM3jiQOM0MizazGcmJJj0Nk9R5mtn6LJ7ckUEQP2HOsYx9Jo
	 JBo786vOiZY32IlvEbhKf1TzN2VdD5yA4M+jGROLDcHfVdhx6SzDx8p3op2X9aoFOBYAM
	 W9li47NfnhoB4YqOO1w3t46t+iosGEw1PJFj9FRa2q4rK0RHdoZDJak49Yepg5EIHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=skdMGN77r03KTAywQvtyE+kh3DZ0ylMqBJ2g3Tofzd0=;
	b=n9F8Esy+mEPcLk7I5/tMeC5qXBwc2ENAA/V0C7jooG97eRhC+YahTkx+630uGSJjZavG
	 FqjCF/WxoSaHBklJtVxZ1tRTxKA59RCHvxx9ApN4pVLbmTqrcV9AMsmDsn8ReRjpCNpbc
	 P4EmsdQvXdHUIDjHNSfprOa2Qt7LZzUkvzHVRdDsCL/smqCWhxRmin8BvNvYZvcNUb40e
	 zWWb0+ExNl/p7EDY9kcd+qsEqo+siJTPlnESBc7jKeNmMNWwrNnyEGrvx1KvdRg0F9hxE
	 MFohekCkGNY1U9VtGHAuFa+rYoVe8lQwj2RYjTCaMaBgjZgAxX8nWEOSFOAUnL+NeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kmC/T3Tm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCAE606A31D
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 10:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmC/T3Tm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12AE21F00936;
	Sat, 12 Dec 2026 10:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069778;
	bh=skdMGN77r03KTAywQvtyE+kh3DZ0ylMqBJ2g3Tofzd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kmC/T3TmfGA3XedPmbnK6N9T1J6VirjuXlY++8crFOrgW+0kzYmd+N36RAvXpVL9t
	 S72v+81Byd6RxY8Jv6yvpQCtNHj6t/U0XYXMKHiNWytiCoT0lE5Wqw7gjhRrYsmlIr
	 OOZyySjt8BSUOs7IpbLcslrm+7tJVHKY/lWABS3rabnKm/3mEnm8G8k9Zn6cnUBaYB
	 97uhgwPGM1r1oxhm1ui08Vv+qpwwCymeCbfd3UBchyZ9vF2x+S7y0RUZEKs4gVmt2H
	 zwkFv88emc0YAY3Dfy2Z4KP/AJpOtfIJforQZ8t7GcksqSZqDsKLmloZvs4cwz513A
	 aL2LfDqs4uYLg==
Message-ID: <sashiko-outbox-265356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/6] watchdog: booke_wdt: tell the watchdog core
 about a running watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212094845.605218-6-rosenp@gmail.com>
References: <20261212094845.605218-1-rosenp@gmail.com>
 <20261212094845.605218-6-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 10:02:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: booke_wdt: early boot clears e500 TCR period before
  running check
--

commit f51422cf30d38249c6eb60dd2af94550860b0720
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: tell the watchdog core about a running watchdog

This commit checks SPRN_TCR across all CPUs during booke_wdt_init() to
detect a watchdog already started by a bootloader, kexec, or module
reload, re-arms it across CPUs, and sets WDOG_HW_RUNNING so the watchdog
core pings it until userspace opens the device.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 6974d4e76059e..a02527f811dc2 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c

[ ... ]

> @@ -271,6 +279,22 @@ static void __booke_wdt_clear_reset(void *data)
>  	}
>  }
> =20
> +/*
> + * TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the watc=
hdog
> + * was started, by the bootloader, a previous kernel or this driver befo=
re it
> + * was reloaded. Where WDT_CAN_STOP, a stopped watchdog has period 0, wh=
ich
> + * practically never expires.
> + */
> +static void __booke_wdt_check_running(void *data)
> +{
> +	unsigned long *running =3D data;
> +	u32 val =3D mfspr(SPRN_TCR);
> +
> +	if ((val & TCR_WRC_MASK) &&
> +	    (!WDT_CAN_STOP || (val & WDTP_MASK)))
> +		set_bit(0, running);
> +}

[Severity: Medium]
Does early powerpc boot clear the e500 watchdog period in SPRN_TCR before
__booke_wdt_check_running() runs?

On 32-bit e500 (CONFIG_PPC_85xx), start_cpu_decrementer() runs on every CPU
before booke_wdt_init() and masks SPRN_TCR with TCR_WP_MASK only, clearing
TCR[WPEXT]:

arch/powerpc/kernel/time.c:start_cpu_decrementer() {
    ...
	tcr &=3D TCR_WP_MASK;	/* Clear all bits except for TCR[WP] */
	tcr |=3D TCR_DIE;		/* Enable decrementer */
	mtspr(SPRN_TCR, tcr);
}

Any pre-boot 6-bit e500 period divisible by 4 has TCR[WP] =3D=3D 0, so clea=
ring
TCR[WPEXT] zeroes WDTP_MASK.  On 64-bit Book3E (CONFIG_PPC_BOOK3E_64),
init_thread_book3e() in arch/powerpc/kernel/exceptions-64e.S writes 0 to
SPRN_TCR on every thread, always clearing both TCR[WP] and TCR[WPEXT].

In both cases, early boot silently stops the hardware watchdog (period 0)
while TCR[WRC] stays latched, so __booke_wdt_check_running() sees
(val & WDTP_MASK) =3D=3D 0 and leaves the watchdog disabled and unmonitored
until userspace opens the device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212094845.6052=
18-1-rosenp@gmail.com?part=3D5
