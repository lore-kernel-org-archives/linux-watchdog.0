Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324433;
	b=nmq6kf7Mpd8kRg/S7XUAHRpG2I7VLvFbeSYxnXY8VDQaeZ4/PhzpPrN473VRmV/kTp7P
	 fP22dutM/BUOHOWW91FJiPboZy17YUC9GKmHEbQ1RBRoP8ICY1CMwMQ++Yn00LIj6tDMG
	 4XHVcax0HWoHh+cWUtkUa0w9IlSCLga+pv7ur1RU+aX/Dh5Ejtdvdu6R1naSCBbZRmlil
	 tefRVUq4FHgihTvDRFHFdl/dkpVkwJkg1QNfNj0M1m5alvAJDQf5RdBtfq0QuNVe4Ik3k
	 S84t8Fnhz0gW6lEq7jrHWarFfejrGs9f5oeBJnatlx8LNGaW+2Fzz2MYFbYAI4WZvPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324433;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VABvrj+LmMm8vSeTSrJA0NdDX0Vhs0N8/Xq+SjM30x4=;
	b=fkiNTrvCrYz1PD6qtLutnp5J+Ps11OW4DUxn0zxdLnBEQ7jHfMb/P/XGWgZGb3gtA3Em
	 CdqQuyY/fMkOxu8fub8riSV9LLinf8ffjeabxwSBvNXH4yBiL3mnk/f2G5gPz9oqwMdkj
	 frG5OZpDYks1E8scEIB2zzcNf/ZBUie5XEYvXqV3gtBxfYeoNXauzFHlb4lD0UhcVr7HI
	 MD3D84+LXt2iw2bFWAVbk5h+heux5hiQMyeItjm21yrucD6qE0x0+g2oIQ9kyU6GRfuba
	 xI2WZTgs7NbIBNv/ELuXDx11sgNZIV86FF77goR0uK47qUzLh0NsX0z8RM1PefxTeBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fod1LNaY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D259C60A262B
	for <linux-watchdog@vger.kernel.org>; Thu,  3 Dec 2026 19:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fod1LNaY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991591F000C2;
	Thu,  3 Dec 2026 19:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796324433;
	bh=VABvrj+LmMm8vSeTSrJA0NdDX0Vhs0N8/Xq+SjM30x4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Fod1LNaY90cP1v5ary7icg4SxZrXctpP+zQ4aOVi9Jxl6NR01E1Dygnuv3NuZs9do
	 //WmzwWOyItNS5oaeasLC/PoTIZYJuMJun6C2WiuWOmkKEi+ecnNM9omOoQJBa2pJR
	 W8JPis8hSYOgo9ibkae2mtYD7VBICJg7mNCOvtQsHxGI1OBoWa+2IGeRFLzxToPIZf
	 BnTr5BtVpI6uypt9+vhspPWiyelZlOEmuCh2kVi5AMFnec7ipH8tp/l/pFb62aEmqB
	 29Rh6E0iK+fFQ8JpzAQpjF0ZIvY9aZjskP52eAfWlRB6OKmWWtqilVMUaXqeHhnPvS
	 dNHHmgRU1//CQ==
Message-ID: <sashiko-outbox-248454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] watchdog: dw_wdt: Guard shared IRQ handler during
 system suspend and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-watchdog@vger.kernel.org
In-Reply-To: <20261203173039.1142495-3-lee@kernel.org>
References: <20261203173039.1142495-1-lee@kernel.org>
 <20261203173039.1142495-3-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:00:33 +0000
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: dw_wdt: smp_store_release() in dw_wdt_resume() does
  not order MMIO
--

commit f1633c3b40a2644c283cea9e5ef06c0e803b416b
Author: Lee Jones <lee@kernel.org>

watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume

This commit tracks suspend state in struct dw_wdt with acquire/release
operations and calls synchronize_irq() in dw_wdt_suspend() so the shared
dw_wdt_irq() handler avoids accessing watchdog registers while clocks are
gated or reset is asserted.

> diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
> index b9a34857810b5..3bf3f54b9356c 100644
> --- a/drivers/watchdog/dw_wdt.c
> +++ b/drivers/watchdog/dw_wdt.c

[ ... ]

> @@ -416,6 +429,9 @@ static int dw_wdt_resume(struct device *dev)
> =20
>  	dw_wdt_ping(&dw_wdt->wdd);
> =20
> +	/* Pairs with smp_load_acquire() in dw_wdt_irq(). */
> +	smp_store_release(&dw_wdt->suspended, false);
> +
>  	return 0;
> =20
>  unprepare_pclk:

[Severity: Medium]
Does smp_store_release(&dw_wdt->suspended, false) order the preceding
MMIO writes in dw_wdt_resume() before dw_wdt_irq() can observe
suspended =3D=3D false on another CPU?

smp_store_release() only orders normal shared memory, not device I/O.
On RISC-V, writel()'s mmiowb_set_pending() is a no-op outside a spinlock
and __smp_store_release() emits RISCV_FENCE(rw, w) without the device
output bit o; on 32-bit ARM SMP, it emits dmb(ish) instead of dsb(st).

Because resume_device_irqs() runs before dw_wdt_resume(), a shared
interrupt on another CPU can race as follows:

CPU0                              CPU1
dw_wdt_resume()
  writel(..., WDOG_TIMEOUT...)
  writel(..., WDOG_CONTROL...)
  dw_wdt_ping()
  smp_store_release(&suspended, false)
                                  dw_wdt_irq()
                                    smp_load_acquire(&suspended)
                                    readl(WDOG_INTERRUPT_STATUS...)
                                      <-- reads before ping reaches HW

When dw_wdt->rst is absent or shared and a pretimeout status bit was
pending before dw_wdt_ping(), dw_wdt_irq() can read a stale non-zero
status and trigger a spurious watchdog_notify_pretimeout(), which panics
the kernel when CONFIG_WATCHDOG_PRETIMEOUT_GOV_PANIC is enabled.

A read-back readl() or an explicit wmb() before smp_store_release()
would ensure the MMIO writes are ordered before suspended is cleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203173039.1142=
495-1-lee@kernel.org?part=3D2
