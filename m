Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446390;
	b=nDhczyKGSeQuR6/uGMbnF0wqMdCz+jfLU3b1zFs0ZglIpardsmT/LjDugNjBg99xM6ad
	 o86YMieCpYcoh8IoCsjyKeLpjni61qozcLzKFJGpFjqGjTRNWg6tHWktcmT3Scy9D8NMz
	 fFxgK+7JHnfO1RJQkyoFHtP1p9fSS8vf+YKNIcBa9PIxr7FqNslDvgHGhItaalicxUDh3
	 CDCFCafhd5H16mS/L3uhPTPPQt3j6v+sOzRUw6oG64ZvM27rstVa3BKGg0B9ecede83F9
	 76AjALv0WhFGRoXNbYdAf9bav0oiHKAYPNGJVz7L/dDIHjYlnsrcWJFid5zW7C6/ZBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446390;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6CvyY9AR3vidXe9YQktWe0PvLOgioTj3RcMEvUSQNo4=;
	b=Ba0CEfJEwkvCa6jlhpn0rmOMyvcY8Pff5vTXK+7CH2Z/+qrv3ucOVPqVFIwbsWd32Idw
	 VVzjJx638LziJKUmUfb1CZBXb11L9oyVAPjzo9Mwmb/PKlFcttSELqlwL217hcWTqRBwq
	 DYIGREfnfyPOvXuRtMbd4uDSbw6rFXU4JFmODyOWwQJSHb0Byxv6kRmPgZW0UZ5JxUbnk
	 96GXiCUQAU7wq/1UMKAemFS56gllbOWvVnVHFUz/vkppMRAcnyhsZ7S7u6fTXihlP9Gfh
	 2FKiwdiy+sN5Ciy/h9xzDqqSANz/nap9qKMJy97xW6ByjCEQ2+hpN1mr2p7xcMO5nYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A61DZcRH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8031606A31D
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 18:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A61DZcRH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0AA1F00936;
	Wed, 16 Dec 2026 18:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446390;
	bh=6CvyY9AR3vidXe9YQktWe0PvLOgioTj3RcMEvUSQNo4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A61DZcRHu1d8m+Q57N4DRant7fAvPPn8C/xmAJM87BYHJ/K0zNbB72VGav6+RgPLT
	 3PleU454LYejAugbMPlUSriid/hCB9dsjOoIuqS0Y5C7nzuKQLUk/9qPubclAauTeF
	 DCzZ3CQ1IfEugsP8tfMi02aXM78uF1qMJGKCocG0o59sx4zQ9coCncNgagZcNmggoV
	 zWbbqZJryPEuXmwvjWdDjbgA5MGcN/+qUgZCMcEVbIYWLrw/OULtZeVE2Cfc5rDMik
	 OcK8CcuGY310hl1zJCTag62+SU4biYgdnOLmP4BfbORLNUXEby48cYpaaNtNdY756u
	 r9q+M9a2ZApsQ==
Message-ID: <sashiko-outbox-273656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] irqchip/gic-v3: Make NMI EOI safe against
 concurrent affinity updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Rungta" <mrungta@google.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261216182337.2106581-2-mrungta@google.com>
References: <20261216182337.2106581-1-mrungta@google.com>
 <20261216182337.2106581-2-mrungta@google.com>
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
Date: Wed, 16 Dec 2026 18:39:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] irqchip/gic-v3: EOImode 0 double-deactivation race in
  gic_eoi_irq()
--

commit f466d1851814c2f97bac24143d41939b81056a4b
Author: Mayank Rungta <mrungta@google.com>

irqchip/gic-v3: Make NMI EOI safe against concurrent affinity updates

This patch unconditionally takes the GIC-700 erratum 2941627 deactivation
path for non-per-CPU SPI and ESPI NMIs, and wraps immutable irq_data state
reads in NMI EOI with data_race().

> diff --git a/drivers/irqchip/irq-gic-v3.c b/drivers/irqchip/irq-gic-v3.c
> index 94873646d46fb..ab7c7a6e384b1 100644
> --- a/drivers/irqchip/irq-gic-v3.c
> +++ b/drivers/irqchip/irq-gic-v3.c
> @@ -660,13 +660,17 @@ static bool gic_arm64_erratum_2941627_needed(struct=
 irq_data *d)
>  	range =3D get_intid_range(d);
> =20
>  	/*
> -	 * The workaround is needed if the IRQ is an SPI and
> -	 * the target cpu is different from the one we are
> -	 * executing on.
> +	 * The workaround is needed if the IRQ is an SPI and the target CPU is
> +	 * different from the one we are executing on. Because handle_fasteoi_n=
mi()
> +	 * invokes EOI without desc->lock, a migratable (non-per-CPU) SPI NMI c=
an
> +	 * race with gic_set_affinity(); always apply the workaround in that ca=
se
> +	 * to avoid reading effective_affinity locklessly (IRQD_PER_CPU is
> +	 * immutable while active).
>  	 */
>  	return (range =3D=3D SPI_RANGE || range =3D=3D ESPI_RANGE) &&
> -		!cpumask_test_cpu(raw_smp_processor_id(),
> -				  irq_data_get_effective_affinity_mask(d));
> +		((in_nmi() && !data_race(irqd_is_per_cpu(d))) ||
> +		 !cpumask_test_cpu(raw_smp_processor_id(),
> +				   irq_data_get_effective_affinity_mask(d)));
>  }

[Severity: Medium]
In EOImode 0, can unconditionally returning true here cause gic_eoi_irq()
to clear the Active bit of a newly activated NMI running on another CPU?

When booting without EL2 (!is_hyp_mode_available()), gic_enable_nmi_support=
()
sets IRQCHIP_SUPPORTS_NMI on gic_chip (EOImode 0).  In gic_eoi_irq(),
ICC_EOIR1_EL1 already deactivates the SPI before GICD_ICACTIVER runs, so an
awake migration target can re-activate it in between:

CPU0                                   CPU1
handle_fasteoi_nmi()
  gic_eoi_irq()
    write_gicreg(..., ICC_EOIR1_EL1)
    isb()                              gic_set_affinity() -> CPU1
                                       <NMI>
                                         read ICC_IAR1_EL1 (sets Active)
                                         handle_fasteoi_nmi()
                                           action->handler()
    gic_arm64_erratum_2941627_needed()
    dsb(sy)
    gic_poke_irq(d, GICD_ICACTIVER)    <-- clears CPU1's Active bit

Because handle_fasteoi_nmi() runs without desc->lock and does not set
IRQD_IRQ_INPROGRESS, it relies on the GIC Active bit to serialize delivery
and indicate in-progress execution.

Clearing CPU1's Active bit lets synchronize_irq() (via __synchronize_hardir=
q()
and IRQCHIP_STATE_ACTIVE) return while CPU1 is still in action->handler(),
and allows the Distributor to re-deliver the SPI concurrently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216182337.2106=
581-1-mrungta@google.com?part=3D1
