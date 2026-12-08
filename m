Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735161;
	b=Wl6YDoRatyOJIKiRRTqRByvqzEaKchVBAM1C87mGK22B9lcCsTNPZj0dPUTByPcjWz5o
	 cM4Zbk5OEjlHMRFkeNpv+00BPptOlSM5+GelfVSx5UNJcJXqnGpwrZgAJjhQs5gfuI2mn
	 iYcFZxNvuKo5ueAaq00m7xeB8/dSB/wp5Y0ddJNJyRXttEPZr3ubsTyVZ6UAOPSqBSLaG
	 8ByXM5ZtwET3GddwzbzsQCobf1aVfJVNXvWTLZ1fUnRUMatX/Ux/ZroTsjNi5EAGi1RDs
	 koR2KKwlnEH3Z+WMQ+EtlIOvt2MVg86cnavvpVAyRWzYqoZoFoZWFj4Xig1/fnzGtHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EHB7Bg44icQ/29KCTlfezVIdPX7c4mcsG4l+Tt0b/WY=;
	b=VMDGa7wawA9nFVuJ5OBAdkm9c3A1leDOrmNof7yTZ/4V1UXNe9fSdI/n7EhRvrhbNtEL
	 oKZ+yOWb4VqK2SXKNriSzMN/UQiFeHIyRgHaQmuSmt960BhPj2FG7+dHRav1NTxmWMkln
	 82+OCYPj8cdsXNi0NNslopOVat7mrSyRN17JOr8tzvTWb4S6i1vIn8X9GWT5Efx3VXTfs
	 M4gyikvAlnLmF5OgFfdneTESu491v6uvC4nCikNvdPln9SXCzcuVg8nNzTqnJuBRzR426
	 2zSj2QVlDWgjKi6ianEH1oLJoKR7cvBX0gIigPPnNHKg5diB4tSViRKqiKSjqlccp7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPzXE1Hp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EA7606A32D
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 13:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPzXE1Hp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DE781F00936;
	Tue,  8 Dec 2026 13:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735161;
	bh=EHB7Bg44icQ/29KCTlfezVIdPX7c4mcsG4l+Tt0b/WY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aPzXE1HpNy+Vxzfo652/JDLOy1fJtGuuJ28Ozf25QOtClxibQtY9keP9WvqueIz90
	 igZK0UeRYYaBY0qs5U+BdObR0CQMBhRds5hJttQ+1WV7WA2Pup3K6HaQ7kze+BVc6C
	 s96nm8BcORN7DlqFr0cPB5i4sOptwSyaEjRxGppk5V+S92zVtuZ0nuDyHkWHTImB1c
	 7dBNKhMwZGv868c+TAn0MEwrM+2Dzi4o1HXbv83ZvjfieYFEBga7fAmcQB/HmCcKWo
	 +gpdIeKdqor3G5sC7qj5LCtUM9o/Y7yyCQ6WU1c8xxR22o2EybGeujZnYeqkN7G+Zc
	 EqaJpmGmY60Tg==
Message-ID: <sashiko-outbox-256570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] watchdog: dw_wdt: Guard shared IRQ handler
 during system suspend and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-watchdog@vger.kernel.org
In-Reply-To: <20261208125014.4059679-3-lee@kernel.org>
References: <20261208125014.4059679-1-lee@kernel.org>
 <20261208125014.4059679-3-lee@kernel.org>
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
Date: Tue, 08 Dec 2026 13:06:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: dw_wdt: missing I/O barriers around
  dw_wdt->suspended
--

commit a8cced468daa973ee72cdd7b9809dc38dd998a79
Author: Lee Jones <lee@kernel.org>

watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume

This commit tracks suspended state in struct dw_wdt so the shared
dw_wdt_irq() handler avoids accessing registers while the watchdog is in
reset and unclocked during suspend and resume.

> diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
> index b9a34857810b5..65829e4d48b3e 100644
> --- a/drivers/watchdog/dw_wdt.c
> +++ b/drivers/watchdog/dw_wdt.c

[ ... ]

> @@ -363,6 +365,10 @@ static irqreturn_t dw_wdt_irq(int irq, void *devid)
>  	struct dw_wdt *dw_wdt =3D devid;
>  	u32 val;
> =20
> +	/* Pairs with smp_store_release() in dw_wdt_resume() and error path. */
> +	if (smp_load_acquire(&dw_wdt->suspended))
> +		return IRQ_NONE;
> +
>  	/*
>  	 * We don't clear the IRQ status. It's supposed to be done by the
>  	 * following ping operations.

[ ... ]

> @@ -416,6 +429,12 @@ static int dw_wdt_resume(struct device *dev)
> =20
>  	dw_wdt_ping(&dw_wdt->wdd);
> =20
> +	/* Flush posted MMIO writes before unmasking the shared IRQ handler. */
> +	readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
> +
> +	/* Pairs with smp_load_acquire() in dw_wdt_irq(). */
> +	smp_store_release(&dw_wdt->suspended, false);
> +
>  	return 0;
> =20
>  unprepare_pclk:

[Severity: Medium]
Do smp_store_release() in dw_wdt_resume() and smp_load_acquire() in
dw_wdt_irq() actually order the MMIO accesses against dw_wdt->suspended?

The smp_*() barriers only order normal memory, not device I/O space.  On
RISC-V SMP (where snps,dw-wdt is used in k210.dtsi), readl() ends with
fence i, ir, which does not order against subsequent memory writes, and
smp_store_release() emits fence rw, w, which excludes I/O.

In dw_wdt_irq(), smp_load_acquire() emits fence r, rw and readl() has an
empty __io_br(), so the status register read is not ordered after the load
of dw_wdt->suspended either.

If a shared interrupt fires on another CPU during resume, dw_wdt_irq() can
read a stale WDOG_INTERRUPT_STATUS_REG_OFFSET before dw_wdt_ping() takes
effect and raise a spurious pretimeout notification, which panics the
system under the panic pretimeout governor.

Using mb() after the readl() flush before clearing dw_wdt->suspended in
dw_wdt_resume(), paired with rmb() or mb() before readl() in dw_wdt_irq()
(or a spinlock so mmiowb applies), would order the MMIO accesses portably.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208125014.4059=
679-1-lee@kernel.org?part=3D2
