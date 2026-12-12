Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041831;
	b=HlNxJzcP4D3d+M5YjSqqtHBIqFEsdVjoszIJTCcqoFR0qxmkHm8UuJA/b+wzDIz42NP8
	 C1qm0XyIL7FaeBg3ikXfO1F/acgeTHv76n4M6iNsmbK8IrQDK18TgKtmf475OnWwKyPeO
	 pyq989L/4jPhgeoOW3IrDAt9cZKbWB0tRUBjr34LUpCxN4RvPQxjYtO0KcCs1gFPmCAJ1
	 EpG5ijp+szMd8Jph8+kRLXQEF6gUGFh34T4KPxWk7fIhR33el6zDZHa1tszWFddE3oBhs
	 VhInTkNXYllq6vF8AN33zC89/j+xzuoCYiGVx6MWz9xq/vd2Ca5CEKbgW6eZzd98Ffg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mdb9fqmNoq0C9rlVBWaPgmB68DBR29NtSVTWpYgz+PI=;
	b=GmuSxfKtTLD0VH/6i2LCGI97qyVaLlndCh4kn13LJcSUZpgD+JvEVKHmWSgUdMYlvzyy
	 8YtLohz7fMXPVDqkafI4s+usEP59klXo03ILvo3dHaOvX/O66eaqUDi4FFA1zGQTkpWz3
	 LPFLz67yQhGWdOz0/3Jw0x8U5dHmEJOKRVimwCLF1pWK9QcFcUI4+MWmjAtLOTIuThQne
	 yTm2VrKPICJdqrYM/ZSiN2Xg+4vzA2NXNa9H9cCLqQNKr4AcWspIjmh8z4J5ccjR8yqrN
	 SSgOfetmVF6nGctQxNTFzAs+SNGtuDDRPV0fiRP9jaC4NSe6TB5EhriiY3imr0dR60g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtojs1yL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F0B606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 02:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtojs1yL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2587E1F01562;
	Sat, 12 Dec 2026 02:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797041831;
	bh=mdb9fqmNoq0C9rlVBWaPgmB68DBR29NtSVTWpYgz+PI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gtojs1yLJAO/QhtEK2s8zQ8X4yKgnYPlvEzaoUbCTQiD+UKeZsq5fZjB/7+rTn+QH
	 b9FsLsNnlWezFWe81WFc5blEOn7Bcu1aqtq9b0je4fuZugpbLlFFn3CBFOoYfZ0r5/
	 tC9bvg+FVKM7xFOAi9DIUYA78fnS8P3+G/jIKEAIQlujpxU8z3QCPI2AW/KHTnMKVO
	 4TKystgxJMS3AIyl+zcLt+C4LkmFtbWQ2a5W6G3EFy0RI8AbKZ9YIQtz79PWt0NUhV
	 CVc7m0Q/UJXhsSu5r13haTpv56puzoqCVbz8vB580FTaL76PB/jRt458jOmLEgPXch
	 5jFHCF5YOxaEA==
Message-ID: <sashiko-outbox-264885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 5/5] watchdog: booke_wdt: clean up stale comments and
 messages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212020652.777628-6-rosenp@gmail.com>
References: <20261212020652.777628-1-rosenp@gmail.com>
 <20261212020652.777628-6-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 02:17:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] watchdog: booke_wdt: per-CPU TSR/TCR accessed only on current
  CPU in init
--

commit 21e28dc55273f89e980bbd18c1dd6561472ef4f4
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: clean up stale comments and messages

This commit updates the Kconfig help text and top-of-file comment for the
current module parameters and 4xx period encoding, and removes the stale
maintainer line, boot message, and redundant MODULE_ALIAS().

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 7e2aba4d09459..11f7b0ad5cfe1 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c

[ ... ]

> @@ -264,7 +262,6 @@ static int __init booke_wdt_init(void)
>  {
>  	int ret =3D 0;
> =20
> -	pr_info("powerpc book-e watchdog driver loaded\n");
>  	booke_wdt_info.firmware_version =3D cur_cpu_spec->pvr_value;
> =20
>  	/*

[Severity: High]
Does booke_wdt_init() miss an armed watchdog or reset status on SMP Book-E
systems?

SPRN_TCR and SPRN_TSR are per-CPU registers on Book-E, but the checks from
commit "watchdog: booke_wdt: report resets forced by the watchdog" and comm=
it
"watchdog: booke_wdt: tell the watchdog core about a running watchdog" only
access them on the current CPU:

drivers/watchdog/booke_wdt.c:booke_wdt_init() {
	...
	if (mfspr(SPRN_TSR) & TSR_WRS(3)) {
		booke_wdt_dev.bootstatus =3D WDIOF_CARDRESET;
		mtspr(SPRN_TSR, TSR_WRS(3));
	}
	...
	if (mfspr(SPRN_TCR) & TCR_WRC_MASK)
		set_bit(WDOG_HW_RUNNING, &booke_wdt_dev.status);
	...
}

If U-Boot armed the watchdog on CPU 0 and booke_wdt_init() runs on another
CPU, mfspr(SPRN_TCR) sees TCR[WRC] clear and leaves WDOG_HW_RUNNING unset, =
so
the watchdog core never pings it and the board resets.

Similarly, reading and clearing SPRN_TSR only on the current CPU misses
WDIOF_CARDRESET if another CPU forced the reset and leaves stale TSR[WRS]
bits set on other CPUs.

Checking both registers and clearing TSR[WRS] via synchronous
on_each_cpu(..., 1) across all online CPUs would cover all CPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212020652.7776=
28-1-rosenp@gmail.com?part=3D5
