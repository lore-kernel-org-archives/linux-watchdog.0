Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446233;
	b=eMRjH6Xwmg4O5asKeFVNFvoV3os5jiN4tZRmWUMe9lROeq51GNxnTF9PA79qWcZFBid/
	 RYKE12OP6d80Xyn/+d/sVE52CJnLRYFROXI3wW+EhyON0AiQ8jp7M8tlkx/MAts68KOxk
	 U+B/nHYJbLZEm5u29Mdj1YFMqI/+LAzjFk0ai2aozpU20hSJChdxiXP7qJ2pYAHxF2Wzh
	 LT2zQ4DW9meN7u0XWRBo/DWTRRRgMsu9DIiaUMj+RL63r/4NNIhLeHL2zB4au5IIxu780
	 GMCL+xzLHK6urucJKrCNkPrOMt5A1pYCZ5I8UBzL1vKQW/hYjLW2Jv87b86BYZNP3gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3r7KHQOba2U/bQHur9KKE+Zjl+vMkqvLnrG2A7STC6Q=;
	b=26FH/iOQfek4/J0I34mQcy5fcHL4980fsKXxKce8a/PUy5/oLamPXG41mRxaLNEWmbDR
	 ooPLfQZ5EssJFa4rRZG1iEGDp0a2jgfL0HZvFanzFnKfuktAza9fTZ0tHS7whc0ZHqjtS
	 GhEIr9DL+vz5IB4TZgWh7XM0C/GoM3aGpPWvWEILLVFD1JM8IZUWf0MAtvpCh7+jXG4au
	 dhceGjMUS4mvLV8a1gZJ0cZdvBju3ckengpI5t1jfBCO3gsp+KabBawBlVqcI1s5amihg
	 D8kVWFhS5TOGNAB/ePHYaoVnzuyLbCTiddgtBxT3iVWpNDixOoG1Y3uVkl1X0M2i75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4fljana;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD901606A31D
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 18:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4fljana
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850C81F00936;
	Wed, 16 Dec 2026 18:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446233;
	bh=3r7KHQOba2U/bQHur9KKE+Zjl+vMkqvLnrG2A7STC6Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z4fljanaRUwcH4v/6zBy9xQu4hXNbwj9jdi6X7sa+dKaJ97wj2YUh4+gHX/r3AwHL
	 FYua+qgaLHdmX+54Bp7KZmUUB1xjS6d9TFh4VBd3izIIamJ7zs/V6iTEp3cOP9VX4B
	 K4G86xQTq0bgfaK6qZtwNhF4b8MGncvjHBJa5z9DH3yBBcwbRyH5/Evra1eru9h1dL
	 uKVLcxU/s0NV9eLptGZhy6a/5N6q82cMQJHKFBm0q7Bb4gF3JVjkLM1CXhIvxpawSX
	 izVlOROORhhNmu4ODVKZyeTYonyQgIz9+3FaGCiGu+gh7rCZVRGdJ9oe89mGPxZKKv
	 iVY+YfOgSqWjQ==
Message-ID: <sashiko-outbox-273652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/5] genirq: Allow global interrupts in request_nmi()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Rungta" <mrungta@google.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261216182337.2106581-3-mrungta@google.com>
References: <20261216182337.2106581-1-mrungta@google.com>
 <20261216182337.2106581-3-mrungta@google.com>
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
Date: Wed, 16 Dec 2026 18:37:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] genirq: __cleanup_nmi() clears IRQS_NMI without updating
  desc->tot_count
--

commit bad3fa9a4d00f2ed4c91f358b05f7c3c2d1e75ab
Author: Mayank Rungta <mrungta@google.com>

genirq: Allow global interrupts in request_nmi()

This commit drops the mandatory IRQF_PERCPU requirement and forced
IRQF_NOBALANCING flag in request_nmi(), and updates irq_seq_show() to check
irq_is_nmi() so /proc/interrupts still emits per-CPU counts for global NMIs.

> diff --git a/kernel/irq/proc.c b/kernel/irq/proc.c
> index 0c0df16de5816..19b344db1ea0f 100644
> --- a/kernel/irq/proc.c
> +++ b/kernel/irq/proc.c
> @@ -559,10 +559,12 @@ static int irq_seq_show(struct seq_file *p, void *v)
>  	seq_putc(p, ':');
> =20
>  	/*
> -	 * Always output per CPU interrupts. Output device interrupts only when
> -	 * desc::tot_count is not zero.
> +	 * Always output per CPU and NMI interrupts, as NMI handlers only
> +	 * update per-CPU kstat counters and leave desc::tot_count zero.
> +	 * Output other device interrupts only when desc::tot_count is not zero.
>  	 */
>  	if (irq_settings_is_per_cpu(desc) || irq_settings_is_per_cpu_devid(desc=
) ||
> +	    data_race(irq_is_nmi(desc)) ||
>  	    data_race(desc->tot_count))
>  		irq_proc_emit_counts(p, &desc->kstat_irqs->cnt);
>  	else

[Severity: Low]
Does free_nmi() on a non-IRQF_PERCPU NMI leave desc->tot_count at zero after
__cleanup_nmi() clears IRQS_NMI?

Before this patch, request_nmi() required IRQF_PERCPU, so _IRQ_PER_CPU stay=
ed
set on the descriptor after free_nmi().  Without IRQF_PERCPU, once
__cleanup_nmi() clears IRQS_NMI, kstat_irqs_desc() falls back to
desc->tot_count, dropping the /proc/stat per-IRQ count back to zero.

If the IRQ line is later reused via request_irq(), /proc/interrupts hides t=
he
prior NMI count until the first regular interrupt arrives, while /proc/stat
permanently undercounts.  Should __cleanup_nmi() fold the per-CPU
desc->kstat_irqs->cnt total into desc->tot_count before clearing IRQS_NMI?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216182337.2106=
581-1-mrungta@google.com?part=3D2
