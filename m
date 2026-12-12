Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051613;
	b=3sBSuOBybVdfoI5sgFaalJhOjO+gi086/QTPq0zaEXCbV7UTQ6skszpKogbAA/DUfOAH
	 Bh7CPFBgehFpn6eXlEiheUuhfXB+RhUxE8IQvcpEYfg5QlGGHK0RHYvjdSDzTRnLv3YYi
	 Q9XdVWUnkeOjhlEaQzGPvjygft/REzIcyAccxnjklIDhmJYnf5sngKRDZM0X/F9GANV9L
	 ovG3SEru3C9WldnUaDj7ESo+ITTl/q89ewJQyaPA1y+oCukHGsmGPNUTQxF294VooiY5B
	 FHeF6+e0G6E2fUrUzRk5p1C6y2s+ihD43TxaE69AtOwKM5dTFaTdxhPbUnbp/rLPWIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aEcsG9M7FMqSOly64r++N4q1eLryUD+Ij04v2oaxk84=;
	b=H3UEt9xQIQgd1utgcf5IRqxxv7F221hOOYvU0kNHGp5WpXjtkKQFonZNIYiQypfg1DwZ
	 LZW60r52tsHgWMYTq2FzqGJuoeqCoS4lqIhnHxUrQOyP7HhCEoIhlgNDwAyBI/PaZqjWc
	 lSW+coeKMNO2Gw2+K4ulPN0tc5gJnX7uTeKGx3Bcky1O6EONd4Bgjc/I9dnKzm9wLGXIo
	 Ur/Fa1dEjbhcxVVuVjXygExNFs5tRIKNjAqiqS+I4uSr+KWpPiLHJRMkM0DUczTJs7At/
	 fxH/iBPEtOiry9PrYPmuceohWYN1QD1W3qaw6aePKZdQqfJ4tbW3Ra19aP/Jo4/6cdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDtnZUJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27FE606A325
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 05:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDtnZUJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0F81F00936;
	Sat, 12 Dec 2026 05:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797051613;
	bh=aEcsG9M7FMqSOly64r++N4q1eLryUD+Ij04v2oaxk84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gDtnZUJX8+maqsf9t7i4peH2nQxYJSjK2ung00CY0ltNVpmjUEnrXjxgRjNcsdXzs
	 XQJZMtr37ScWjveWADzd/jP7n7yyBREPMUFRtharr7qCdianZqetOszp/B8RBqBsBE
	 xsMurXXTaXcsCxCSl4lX6xw8q5dTVV3jxxPKXLCsj7i217YYxQCeAfPhqUhiJzWkvc
	 L2TU8yy2lEDHEkLccQlMCJcE+aEl+h455HFDHrkGrQAaL2eF72IwANHRBLms4NcOI1
	 XZrC9zLHuwMoONzXhQOdy60vEJqChTfz2O11v1ZWZ8PtKD3aBxEzjuDRgfE9qJisia
	 3T93CPUiOeerg==
Message-ID: <sashiko-outbox-265041@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] watchdog: booke_wdt: tell the watchdog core
 about a running watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212044430.1401390-6-rosenp@gmail.com>
References: <20261212044430.1401390-1-rosenp@gmail.com>
 <20261212044430.1401390-6-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 05:00:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: booke_wdt: early boot clears TCR period before
  running check
--

commit 368e19e1682d96adc91d7c6ba4bd0a88ffbb494c
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: tell the watchdog core about a running watchdog

This commit checks all CPUs for an already running Book-E watchdog during
initialization, re-enables it across CPUs while preserving an existing
TCR[WRC] reset type, and sets WDOG_HW_RUNNING so the watchdog core pings
it until userspace opens the device.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index db4c838129af7..f12610b998ae9 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c

[ ... ]

> @@ -263,6 +271,22 @@ static void __booke_wdt_clear_reset(void *data)
>  	}
>  }
> =20
> +/*
> + * TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the watc=
hdog
> + * was started, by the bootloader, a previous kernel or this driver befo=
re it
> + * was reloaded. On e500 a stopped watchdog has period 0, which practica=
lly
> + * never expires.
> + */
> +static void __booke_wdt_check_running(void *data)
> +{
> +	unsigned long *running =3D data;
> +	u32 val =3D mfspr(SPRN_TCR);
> +
> +	if ((val & TCR_WRC_MASK) &&
> +	    (!IS_ENABLED(CONFIG_PPC_E500) || (val & WDTP_MASK)))
> +		set_bit(0, running);
> +}

[Severity: Medium]
Can __booke_wdt_check_running() rely on WDTP_MASK surviving early boot on
CONFIG_PPC_E500?

During early boot, start_cpu_decrementer() runs on every CPU before
booke_wdt_init() and preserves only TCR_WP_MASK:

arch/powerpc/kernel/time.c:start_cpu_decrementer() {
    ...
	tcr &=3D TCR_WP_MASK;	/* Clear all bits except for TCR[WP] */
	tcr |=3D TCR_DIE;		/* Enable decrementer */
	mtspr(SPRN_TCR, tcr);
    ...
}

Because TCR_WP_MASK covers only TCR[WP] and not the 4-bit e500 WPEXT field,
this clears WPEXT while TCR[WRC] stays latched.  For any e500 period
divisible by 4, WDTP_MASK becomes 0, so __booke_wdt_check_running() misses
the running watchdog and leaves it stopped and unmonitored.

On 64-bit Book3E (CONFIG_PPC_BOOK3E_64, which selects CONFIG_PPC_E500),
init_thread_book3e() clears SPRN_TCR unconditionally on every CPU:

arch/powerpc/kernel/exceptions-64e.S:init_thread_book3e() {
    ...
	/* disable all timers and clear out status */
	li	r3,0
	mtspr	SPRN_TCR,r3
    ...
}

This wipes both WP and WPEXT while TCR[WRC] remains set, so
__booke_wdt_check_running() always sees (val & WDTP_MASK) =3D=3D 0 and cann=
ot
detect a bootloader- or kexec-started watchdog on 64-bit Book3E.  Early
boot would need to preserve the full watchdog period field for this check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212044430.1401=
390-1-rosenp@gmail.com?part=3D5
