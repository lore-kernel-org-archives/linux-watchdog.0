Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035248;
	b=Jy/mAM42umUK3b5gA/zVuHkNAx5o0/C0RmYzRTy3oqnVN04esUUvNpLDfcJ8A3I7gqXw
	 PwHr9bZpScDRptU5MTdWe+CcEVJOYGYqCSfCm4QtDjlQ3Utx9JhL2TDp72zFbxZBTPy7o
	 FUf+5G8+OHxyFbIMTOJWIBoyhPUVwC86NQ+Q2jYwB4ieIrIhyUxzHrbrxR4utLfJ+gmY0
	 h+tnhi3eIq+2esApwIqbq1/y6ucAbO1hoLB0SpDIlLeyEWG8medSxoNsgG6zul9612rQW
	 40wiP/KR48c2wcNzpzWbu8zRXbY+vy1x+iPPZUFOKtZR0/JnqtKElP9Unyb6h3tS5rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035248;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=s72Wcj/cZgLQz85XilLT/8mQIQ0yaER3nHep9xorKXM=;
	b=YMX+PCaoYzBrH2NXIQDm4NSearo4+YPF53ogceNiWAXq0Pr3PePkYo4l96nyY9tAUlFG
	 xekkRgSNL2zjKyVenLKkQ+g3k05AhiHUt5pBejDCDe9c5YnHhH8ut0oGQhW+SL6UVk4C8
	 s7d/2skmp+E4KIe5gEklBjNEE9aYhSUYvBeURjJgJ3nqkgFEQawFmLEo4THOTtbvZj6U0
	 0maRmE3R5MCQ+A1eby7///081c2GJWfAhVufplkvJWVoAf0Ar4Pew3bRxBkEcjOCAnraz
	 iateSuKtFo8pBsrDE7umkRSqxYxkz6qO05iLiXcMphafPjSHDjzmdgVXQGPq4qRGD/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nigYH5Ff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B77606A31A;
	Sat, 12 Dec 2026 00:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nigYH5Ff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B98D1F00936;
	Sat, 12 Dec 2026 00:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797035248;
	bh=s72Wcj/cZgLQz85XilLT/8mQIQ0yaER3nHep9xorKXM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=nigYH5Ff/KBp4UJP7B8LGhiPxqNW3XLFsXMYSWLBHJYXT1zeOLgMSYH3E9vYuxfxN
	 5moPqr+LLUcfgmmIy2m1/Krwkiv5JwCvzAulI3AxleR7K7EcxpMk6XjG4N64MbdwhH
	 2VR4G6RT1BPFtH4ABTyeTi76P6vSRslNt8l4Qf83xmyh8NDs1/yDjNywCoDpr4C0Nf
	 BqmzTcoRmztULtAu+RsVS7vhPiOmmVlM6hcXqmo7MOKYL1TZeDSIC5CrBTWrdVkRDC
	 LeYlfO/w0218nO2V8BEgMChA7uJsNn1C4YRA6e9bTAxGacwZ+ZJWy2HeIB9X72puiJ
	 gX6t1vd/6NJiw==
From: Thomas Gleixner <tglx@kernel.org>
To: Mayank Rungta <mrungta@google.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Radu Rendec
 <radu@rendec.net>
Cc: Marc Zyngier <maz@kernel.org>, Konrad Dybcio
 <konrad.dybcio@oss.qualcomm.com>, linux-watchdog@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, "Kirill A .
 Shutemov" <kas@kernel.org>, Douglas Anderson <dianders@chromium.org>,
 Mayank Rungta <mrungta@google.com>
Subject: Re: [PATCH v4 1/7] genirq: Synchronize in-flight handlers during
 NMI teardown
In-Reply-To: <20261112031629.396819-2-mrungta@google.com>
References: <20261112031629.396819-1-mrungta@google.com>
 <20261112031629.396819-2-mrungta@google.com>
Date: Sat, 12 Dec 2026 01:27:24 +0100
Message-ID: <87a4mbfimr.ffs@fw13>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Nov 11 2026 at 19:16, Mayank Rungta wrote:
> diff --git a/kernel/irq/chip.c b/kernel/irq/chip.c
> index de754db414d1..565cb0233fff 100644
> --- a/kernel/irq/chip.c
> +++ b/kernel/irq/chip.c
> @@ -364,13 +364,19 @@ static void __irq_disable(struct irq_desc *desc, bool mask)
>  		if (mask)
>  			mask_irq(desc);
>  	} else {
> -		irq_state_set_disabled(desc);
>  		if (desc->irq_data.chip->irq_disable) {
>  			desc->irq_data.chip->irq_disable(&desc->irq_data);
>  			irq_state_set_masked(desc);
>  		} else if (mask) {
>  			mask_irq(desc);
>  		}
> +		/*
> +		 * Mask in hardware before setting IRQD_IRQ_DISABLED so a
> +		 * lockless NMI firing before hardware masking completes does
> +		 * not observe IRQD_IRQ_DISABLED, skip its handler, and EOI an
> +		 * unmasked level-triggered line into an infinite NMI storm.
> +		 */
> +		irq_state_set_disabled(desc);
>  	}
>  }

If at all this want's to be split out. This patch is doing way too much
things at once.

The current code is correct because it's fully serialized, but it's
arguable that the state should be set after the masking even without NMI
in mind.

Though this abuse of non-NMI safe state is just wrong. See below.

> @@ -792,21 +798,32 @@ EXPORT_SYMBOL_GPL(handle_fasteoi_irq);
>  void handle_fasteoi_nmi(struct irq_desc *desc)
>  {
>  	struct irq_chip *chip = irq_desc_get_chip(desc);
> -	struct irqaction *action = desc->action;
>  	unsigned int irq = irq_desc_get_irq(desc);
> +	struct irqaction *action;
>  	irqreturn_t res;
>  
> -	__kstat_incr_irqs_this_cpu(desc);
> +	atomic_inc(&desc->nmi_active);
> +	/* Ensure nmi_active is visible before reading action or disabled state */
> +	smp_mb__after_atomic();

Seriously?

You want to inflict an atomic operation _and_ a full smp barrier into
the NMI hotpath just to be able to tear down a NMI and thereby
inflicting the penalty on everyone. And then you use a racy access in
irqd_disabled() to figure out state, which will be flagged by KCSAN in
no time.

The point is that the NMI handler has to be as low overhead as possible
and the overhead in the teardown synchronization path does not matter at
all.

Though you decided to "design" for an easy synchronization path by
making the hotpath more expensive, where "design" means "add enough duct
tape to make it work".

Stop abusing existing infrastructure and create a mechanism which is
explicitly designed for the NMI use case and avoids all this insanity.

It's not rocket science to come up with something sane.

But before we debate that I want a coherent explanation why removing an
installed watchdog is useful for a production environment. It's surely
useful for development and testing, but that does not justify adding
overhead to everyone just because it's conveniant to you.

If you can't come up with a coherent explanation for that, I'm not going
to waste time on discussions about a proper design.

Thanks,

        tglx




