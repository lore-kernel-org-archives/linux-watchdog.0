Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061230;
	b=xDVKlzIMdBmzVz5/UZTcYywOkQnNkAIhxq8TWrNBe7Op5+lbSu20InoS7Tm7ExKIT/j/
	 ivl6V7cgYJvpPlLZ1+OcX9o/o77eVgY2ni5pBAlZrsS6HG74VO0gDhVejMazE4R1RtIuS
	 EXjC/1/G8HpiM253qSL1E668n9hOSALVe/9S63rbKuUx5gLfhYFnQh9+OZunLbTex61Lz
	 Vas5Ynn0UqdYkd7E6Yk2gju5LgauvXAXrWJ8Ugi7Y+Ur2FX0U/fxk2i8DLw19UkepSHw1
	 8B6oLMNI2KLAH3E5ggLS2HbLcZZbbG/4Jav5zaHML+ISnflydHGkAmc/y0J0SaGVdAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jXcaRkRNV0/OVvb2sxKNJXS5EADoyxx9fk4g1i/QsbM=;
	b=VxDcX3ki+K9VI7jhTaMjZZJt4b4HHjhyXXDoqlWQySFrckfKRlYjVuo382bh25xo08zT
	 qFNXZhEidCBUCupnHiSGhSTJ/K1VvSO835YmPuNFtFsSLxuxcOn6Dtp1j8G88jjjqfDOg
	 2HkocV0KuE/rEZaT7/CdDzFYgiy7faDL+r97ZuCnLtfn55jpD0XwU/c1XW75/KwJ47iuw
	 hkGB8F2Q5P6eutc61dds2aGSqnzc/Vy8o4Zj15qxB0IX7jEP1Tit51y3XEBm/A+iIuzg7
	 xx/bsS5BgY/dGw2JCcG1BCmxkOTxGyC+vG3mf2GXPYyWVGK8VE35MLD36lAcosnkvjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz2IHVOr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE07606A31A;
	Sat, 12 Dec 2026 07:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz2IHVOr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77E0C1F00936;
	Sat, 12 Dec 2026 07:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797061229;
	bh=jXcaRkRNV0/OVvb2sxKNJXS5EADoyxx9fk4g1i/QsbM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mz2IHVOr09sIa/At6OPTzji8nIp1RjZoaJogi77JMktuGfGJvwbSjxTEjl8FRcP1A
	 aGkJ2i/w8yTQj+b0K2LwkbQT8g/AGUP5cEwt6m5Y09IB0r9o+m/QFgOSq2znsfepWi
	 qAu6CFdGy4tn/oI06o3ARq0r+16K6RWv/kMsGbk1+8MqAopLQO0ngiFiJhqaK24VR2
	 YrzGuwcHfYHkKChD6fDjHfL/YuG/JTUUAv1LD4FUKg4Ikf6ZW0Ev803b+112w8ppSp
	 6Tgr39IsGwPm5Nt7lediWJ9JNmgF8jd4+SmdwsZYDs/kNq7a6SA35b3kBoRTYDmrLn
	 YJ0I2Tl/e3Irg==
Message-ID: <sashiko-outbox-265167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: pretimeout: Use raw spinlock
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>, linux-watchdog@vger.kernel.org
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261212072755.52338-1-shanshanzhang711@gmail.com>
References: <20261212072755.52338-1-shanshanzhang711@gmail.com>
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
Date: Sat, 12 Dec 2026 07:40:27 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] watchdog: pretimeout: kfree() called under raw_spin_lock_irq()
- [High] watchdog: holding raw pretimeout_lock across governor
  pretimeout() callback
- [Low] watchdog: pretimeout: inaccurate PREEMPT_RT claims in commit
  message
--

commit 21aaba7892ec77bd48226115b5721b0cc286bbdf
Author: ShanShanZhang <shanshanzhang711@gmail.com>

watchdog: pretimeout: Use raw spinlock

This commit converts pretimeout_lock in drivers/watchdog/watchdog_pretimeou=
t.c
from a regular spinlock_t to a raw_spinlock_t and updates all of its lock
and unlock call sites accordingly.

> watchdog_notify_pretimeout() is exported to watchdog drivers and is not
> limited to process context.  It is called from hrtimer callbacks, the
> generic hrtimer-based pretimeout support, softdog, and many hardware
> watchdog interrupt handlers, including those used by aspeed, dw, imx,
> keembay, marvell, mediatek, npcm, orion, pm8916, qcom, realtek,
> renesas, sprd and stm32 devices.
>
> On PREEMPT_RT, pretimeout_lock is a sleeping spinlock_t.  Taking it in
> a hardirq or hrtimer context can trigger sleeping-while-atomic reports,
> stall the interrupt, or block delivery of a pretimeout event.  That is
> particularly severe for watchdog handling because the event may be the
> last diagnostic before a reset and the selected governor may need to
> log, dump state, or panic.
>
> Protect the governor pointer and pretimeout list with a raw spinlock.
> The governors only log, dump backtraces or panic, and the protected
> operations are short list and pointer updates.  The raw lock therefore
> matches the required atomic context without changing non-RT behavior.

[Severity: Low]
Are the PREEMPT_RT context claims in the commit message accurate for the
cited callers?

None of the listed in-tree callers run in hardirq or hard-hrtimer context
on CONFIG_PREEMPT_RT: watchdog_hrtimer_pretimeout and softdog use
HRTIMER_MODE_REL (softirq on PREEMPT_RT), renesas_wwdt uses a threaded
IRQ, imx_sc_wdt runs from a workqueue, and the remaining
devm_request_irq() drivers omit IRQF_NO_THREAD and IRQF_PERCPU so they are
force-threaded.

The last paragraph also states that only short list and pointer updates
are protected, whereas pretimeout_lock is still held across kfree() in
watchdog_unregister_pretimeout() and wdd->gov->pretimeout(wdd) in
watchdog_notify_pretimeout().

> diff --git a/drivers/watchdog/watchdog_pretimeout.c b/drivers/watchdog/wa=
tchdog_pretimeout.c
> index 02e09b9e396da..9a61dd64bbd33 100644
> --- a/drivers/watchdog/watchdog_pretimeout.c
> +++ b/drivers/watchdog/watchdog_pretimeout.c

[ ... ]

> @@ -103,14 +103,14 @@ void watchdog_notify_pretimeout(struct watchdog_dev=
ice *wdd)
>  {
>  	unsigned long flags;
> =20
> -	spin_lock_irqsave(&pretimeout_lock, flags);
> +	raw_spin_lock_irqsave(&pretimeout_lock, flags);
>  	if (!wdd->gov) {
> -		spin_unlock_irqrestore(&pretimeout_lock, flags);
> +		raw_spin_unlock_irqrestore(&pretimeout_lock, flags);
>  		return;
>  	}
> =20
>  	wdd->gov->pretimeout(wdd);
> -	spin_unlock_irqrestore(&pretimeout_lock, flags);
> +	raw_spin_unlock_irqrestore(&pretimeout_lock, flags);
>  }
>  EXPORT_SYMBOL_GPL(watchdog_notify_pretimeout);

[Severity: High]
Can holding raw pretimeout_lock across wdd->gov->pretimeout(wdd) violate
raw lock nesting and stall hard IRQs?

When the dump governor is active, pretimeout_dump() calls
trigger_all_cpu_backtrace().  On sparc64, arch_trigger_cpumask_backtrace()
acquires the non-raw spinlock_t global_cpu_snapshot_lock, which nests a
sleeping lock inside raw pretimeout_lock and triggers a lockdep invalid
wait context splat under CONFIG_PROVE_RAW_LOCK_NESTING.

On CONFIG_PREEMPT_RT, nmi_trigger_cpumask_backtrace() can also busy-wait
with mdelay(1) for up to 10 seconds (NMI_BT_TIMEOUT_SEC) while hard IRQs
and preemption are disabled.

On architectures whose backtrace IPI is maskable (such as arm64 without
SDEI or pseudo-NMI), another CPU spinning in
watchdog_pretimeout_governor_get() with hard IRQs disabled cannot service
that IPI until the 10-second timeout expires.

Protecting wdd->gov with RCU and waiting with synchronize_rcu() in
watchdog_unregister_governor() would avoid holding the raw spinlock across
the governor callback.

[ ... ]

> @@ -205,7 +205,7 @@ void watchdog_unregister_pretimeout(struct watchdog_d=
evice *wdd)
>  	if (!watchdog_have_pretimeout(wdd))
>  		return;
> =20
> -	spin_lock_irq(&pretimeout_lock);
> +	raw_spin_lock_irq(&pretimeout_lock);
>  	wdd->gov =3D NULL;
> =20
>  	list_for_each_entry_safe(p, t, &pretimeout_list, entry) {
> @@ -215,5 +215,5 @@ void watchdog_unregister_pretimeout(struct watchdog_d=
evice *wdd)
>  			break;
>  		}
>  	}
> -	spin_unlock_irq(&pretimeout_lock);
> +	raw_spin_unlock_irq(&pretimeout_lock);
>  }

[Severity: High]
Does watchdog_unregister_pretimeout() still call kfree(p) while holding
raw pretimeout_lock?

kfree() enters slab_free() -> free_to_pcs() / __slab_free(), which acquire
regular spinlock_t locks (such as cpu_sheaves->lock and n->list_lock) that
can sleep on CONFIG_PREEMPT_RT and trigger lockdep invalid wait context
reports under CONFIG_PROVE_RAW_LOCK_NESTING.

Saving the unlinked entry in a local pointer and calling kfree() after
raw_spin_unlock_irq(&pretimeout_lock) avoids freeing under the raw lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212072755.5233=
8-1-shanshanzhang711@gmail.com?part=3D1
