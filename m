Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270931;
	b=EJMO0W9Acd25aemvjAhug2bsyKuw4Mi+zaWed+XCr+lqTsI9i3cNYeU/fSA9Oa8Xz8eY
	 HvT1qNtxcPwuEIvd5ylFIgqSk92GP4o8CIyt+V9EzQ+rYXgaWKzpCTdGr8dxcw4chV6eM
	 Cug7TFMzIYky9ToocHf1OzXk6Za9+D0xmXY7M1tLiErO5OH5JEbuCOfcltu9hxnLjmXjU
	 jEkkTi/44GF7nPOzHLRmLe2mDFBIOdBqv20dEu6keCeK+9CT5j7SNvAtK4tEik6egDK2j
	 ndVKss+pMaKbolQWj/7+nri+QyWrLpTzmluqG3UEQGd5P2Z/voAk8i+dqkrH04v5E1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270931;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=C0xJ+NqW3wAS2jhlY6fNOGBkQx2jJIpVm39uxJ372+w=;
	b=bV0UEvjBJfnVwCSH74wbO9/btr901j9M9Qud+p7kEvasiH4fAuvNu827i8yn2XsCxYQy
	 LTPIbm8k7pyBbQ9zxq+lfNKHT2KZ8iTmXr4fTKJduFrwMX7gYA8KO1XcdZIX53CPa0tZi
	 3ucgqXDjvx/oJKQJhMvBkNBMq9pZEgHh0A+6tfZRNVVsFF5cqsI0YeqJsSSWBVfvvwlee
	 /igCPeJzTYZeyshDMSzBGCwXhaEfAE7yFjVIj/jmFax01P9c4ssm6yDLNkTxMHQQL04m5
	 +cxkHCn6dKuLkuPH5lOvDkyTjusZDrwzlLSO7UoGgg2/H48ivS/8lOQtrJ2Un05SBrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="BkBODX1/";
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657DA606A685
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 17:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657DA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BkBODX1/
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id d88Xxlo8FV16IdAGjxgIiO; Mon, 14 Dec 2026 17:55:25 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dAGix2tyaDPUgdAGjx0mb9; Mon, 14 Dec 2026 17:55:25 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b202d8d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=7cdABMgxPKrNNfd1QGwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=C0xJ+NqW3wAS2jhlY6fNOGBkQx2jJIpVm39uxJ372+w=; b=BkBODX1/bKnh
	rdHSGsPUxvrPbs/HTk+l+tl5feHbiNFB9wCttOys/0pqkAVzzV5FpWSddpgqBhvPW4QMzJZlvte33
	1oRKd2Ew1IGOOWThulUnswm4tF3yVctZxqiosU3ZfT/pbHdNtlNVTKofpp0h2aQ9b+pOr8K+s4Tnt
	sgM3ECpN0ZTEq/1LesF8kPtI3pUzl7gf5L1aDGqmXbjzT+7R8Fh1oBfX/fpZpWnw34cyK0zbycf0C
	AIZug3m3n2n/GEru4rJVm1rBxJ0QW03QnJfeGBkGJu5uInBw1Nuo9m8wVWZacN089hJIIXeJ5Q+HB
	aleB3RhFx2ysyaQvePdf0A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48462 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdAGi-00000002zIU-2GeZ;
	Mon, 14 Dec 2026 23:25:24 +0530
Date: Mon, 14 Dec 2026 09:55:23 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Imre Kaloz <kaloz@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] watchdog: octeon-wdt: fix the period on CN30XX
Message-ID: <2ba7685c-e084-40e7-be45-18653fec1b78@roeck-us.net>
References: <20261214093753.18153-1-kaloz@kernel.org>
 <sashiko-outbox-268241@kernel.org>
 <6c24344b-d739-40c0-88fa-771c453c47d9@app.fastmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6c24344b-d739-40c0-88fa-771c453c47d9@app.fastmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdAGi-00000002zIU-2GeZ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:48462
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIxj6v56FvEbsBsZKSLfO2pCdqrneywM46mRPEmQ28XKFDJ+1VJsxwnh/HkitID9r51z4sZKftC7GRxXi2hTTLem+h9K8b7JCEzD8r7ezShKEN6IuTjA
 ufrMJxSR2keOJ1cjspYsV53RKEKwG4ji8XoWTU04SmnPZ/2AZugqaXjuQ3Op7yvjrL8qmRh6fmG0uBruRGrTTLg1sZzT00ZMDh+AUN/+uo48uwy6sbcKdAnK

On Mon, Dec 14, 2026 at 11:05:34AM +0100, Imre Kaloz wrote:
> On Mon, Dec 14, 2026, at 10:56, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] watchdog: octeon-wdt: wrong 0x80 divisor for CN30XX in
> >   octeon_wdt_init()
> > --
> >
> > commit 09bd9c5734a2fe492feb33e689344f6fd0d2edf3
> > Author: Imre Kaloz <kaloz@kernel.org>
> >
> > watchdog: octeon-wdt: fix the period on CN30XX
> >
> > This commit sets the watchdog clock divisor to 0x80 for OCTEON CN30XX
> > models in octeon_wdt_init().
> >
> >> diff --git a/drivers/watchdog/octeon-wdt-main.c b/drivers/watchdog/octeon-wdt-main.c
> >> index d29a638998475..930c4a2180933 100644
> >> --- a/drivers/watchdog/octeon-wdt-main.c
> >> +++ b/drivers/watchdog/octeon-wdt-main.c
> >> @@ -538,6 +538,8 @@ static int __init octeon_wdt_init(void)
> >>  		divisor = 0x200;
> >>  	else if (OCTEON_IS_MODEL(OCTEON_CN78XX))
> >>  		divisor = 0x400;
> >> +	else if (OCTEON_IS_MODEL(OCTEON_CN30XX))
> >> +		divisor = 0x80;
> >>  	else
> >>  		divisor = 0x100;
> >
> > [Severity: High]
> > Is 0x80 the right watchdog divisor for CN30XX?
> >
> > CN30XX uses the standard CIU1 watchdog block (CVMX_CIU_WDOGX()) driven by
> > the unscaled core clock from prom_init(), where the 24-bit counter
> > decrements every 256 (0x100) cycles like other CIU1 models.  Only CIU2
> > (CN68XX) and CIU3 (CN78XX) changed the prescaler to 0x200 and 0x400.
> >
> > Halving divisor to 0x80 doubles timeout_cnt in octeon_wdt_init() and
> > octeon_wdt_calc_parameters(), so the watchdog fires at twice the
> > configured timeout (e.g., 120 seconds instead of 60).  On 500 MHz CN30XX
> > parts it also reduces max_timeout_sec from 5 to 4, giving an 8s period.
> 
> The divisor is right for CN30XX. On a CN3010 (Netgear WNDAP330, 300 MHz)
> the CIU_WDOG CNT field, read back while it runs, drops by about 2343750 per
> second, which is one decrement every 128 clocks, not 256. With the old 0x100
> divisor the watchdog interrupt fires every 2.5 s for the 5 s period the driver sets
> up (8 interrupts in 20 s); with 0x80 it is 4 in 20 s. The clocksource on that board
> keeps real time, so the factor of two is in the watchdog counter itself.
> 

Not knowing anything about this board / CPU, I asked AI (Gemini Neon) to
evaluate it. Below is its answer. Please have a look, especially at the
suggested follow-ups at the end.

Thanks,
Guenter

---
# Analysis of AI Code Review vs. Submitter Feedback on `octeon-wdt` CN30XX Divisor

## Context

Patch under review (`watchdog: octeon-wdt: fix the period on CN30XX`, by Imre Kaloz):

```c
	if (OCTEON_IS_MODEL(OCTEON_CN68XX))
		divisor = 0x200;
	else if (OCTEON_IS_MODEL(OCTEON_CN78XX))
		divisor = 0x400;
+	else if (OCTEON_IS_MODEL(OCTEON_CN30XX))
+		divisor = 0x80;
	else
		divisor = 0x100;
```

- **AI review claim (`xxx.md`, `[Severity: High]`):** CN30XX uses the standard CIU1 watchdog block (`CVMX_CIU_WDOGX()`) driven by the unscaled core clock from `prom_init()`, where the 24-bit counter decrements every 256 (`0x100`) cycles like other CIU1 models; only CIU2 (CN68XX) and CIU3 (CN78XX) changed the prescaler to `0x200` and `0x400`. Halving `divisor` to `0x80` doubles `timeout_cnt`, firing at twice the configured timeout (and reducing `max_timeout_sec` from 5 to 4 on 500 MHz CN30XX parts, giving an 8 s period).
- **Submitter's response:** Disputes the review, stating that on a CN3010 board (Netgear WNDAP330 at 300 MHz) the `0x80` prescaler is correct.

---

## 1. Where the AI Reviewer Got Its Information

Every claim in `xxx.md` is inferred directly from the existing Linux kernel tree and git history, **not** from a Cavium CN30XX Hardware Reference Manual (those HRMs are NDA-gated and not public/in-tree):

- **"CN30XX uses the standard CIU1 watchdog block (`CVMX_CIU_WDOGX()`)"**:
  Derived from `arch/mips/include/asm/octeon/cvmx-ciu-defs.h:76-89`, where `CVMX_CIU_WDOGX()` only special-cases `OCTEON_CN68XX` (CIU2) and `OCTEON_CNF75XX`/`OCTEON_CN73XX`/`OCTEON_CN78XX` (CIU3); CN30XX falls into `default` (CIU1). Likewise, `union cvmx_ciu_wdogx` (`cvmx-ciu-defs.h:162-174`, and historically commit `c5aa59e88fe41` where `cn30xx`..`cn68xx` all aliased `struct cvmx_ciu_wdogx_s`) shares the same 24-bit `cnt` / 16-bit `len` bitfield layout.
- **"driven by the unscaled core clock from `prom_init()`"**:
  Derived from `arch/mips/cavium-octeon/setup.c:715,734-746`, where OCTEON I (CN3XXX/CN5XXX) sets:
  ```c
  sysinfo->cpu_clock_hz = octeon_bootinfo->eclock_hz;
  ...
  octeon_io_clock_rate = sysinfo->cpu_clock_hz;
  ```
- **"decrements every 256 (`0x100`) cycles like other CIU1 models. Only CIU2 (CN68XX) and CIU3 (CN78XX) changed the prescaler to `0x200` and `0x400`"**:
  Extrapolated directly from the unpatched code and comment in `drivers/watchdog/octeon-wdt-main.c:530-549` and Cavium's git history:
  - `4c076fb41ac93` (original driver, 2010): hardcoded `>> 8` (256) with comment `"decrements every 256 cycles"` and `"maximum timeout of 2^32 * io_clock"`.
  - `0cd4e7a918863` (CN68XX support, 2017): added `divisor = 0x200` for CN68XX.
  - `1d1821b20d4a3` (CN78XX support, 2017): added `divisor = 0x400` for CN78XX.

  A telltale sign that this came purely from the code rather than hardware docs is that it says `"CIU3 (CN78XX)"` changed the prescaler—mirroring `octeon-wdt-main.c`'s `OCTEON_IS_MODEL(OCTEON_CN78XX)` check rather than `OCTEON_FEATURE_CIU3` (which also covers CN73XX and CNF75XX).
- **The 500 MHz / 8 s period math**:
  Pure arithmetic from `drivers/watchdog/octeon-wdt-main.c:449,545-549`:
  - At 500 MHz with `divisor = 0x80`: `((500_000_000 / 128) * 5) >> 8 = 76293 > 65535`, dropping `max_timeout_sec` from 5 to 4 (`timeout_cnt = 61035`).
  - *If* the real hardware prescaler is `0x100`, `61035 * 256 * 256 / 500e6 = 8.0 s`.
  This arithmetic is accurate, but strictly conditional on the premise that CN30XX hardware really uses a `0x100` prescaler.

---

## 2. Take on the AI Review

- **What it got right (raising the question):**
  Questioning an unexplained change to a 15-year-old Cavium-authored hardware constant is legitimate. Cavium engineers wrote and maintained `octeon-wdt-main.c` (and supported `CVMX_BOARD_TYPE_CN3010_EVB_HS5` in-tree) without ever special-casing CN30XX. Architecturally, it would also be surprising for CN38XX (`0x000d00xx`) and CN31XX/CN3020 (`0x000d01xx`) to use `0x100`, CN3010/CN3005 (`0x000d02xx`) to *halve* it to `0x80`, and CN50XX (`0x000d06xx`) to go back to `0x100`.
- **Where it fell short (classic AI-review failure mode):**
  It committed **circular reasoning**—treating the unpatched driver code as hardware ground truth to "prove" a hardware bugfix wrong—and asserted its conclusion with unwarranted certainty (`[Severity: High]`) as if it had verified the CN30XX silicon specification. Without access to the CN30XX HRM or hardware, it should have asked for justification and measurements rather than declaring that CN30XX definitely decrements every 256 cycles.

---

## 3. Take on the Submitter's Feedback

Empirical results on real hardware shouldn't be dismissed—CN30XX (`0x000d02xx`, matching CN3010 and CN3005, not CN3020; see `arch/mips/include/asm/octeon/octeon-model.h:245-267`) is a distinct die, and an undocumented silicon quirk or HRM difference is possible.

However, observing that `0x80` gives the expected period on a single board (Netgear WNDAP330 at 300 MHz) is not yet sufficient on its own to apply `divisor = 0x80` to all `OCTEON_CN30XX` SoCs, because a 2x discrepancy on one board has another plausible root cause:

1. **Wrong `eclock_hz` from the WNDAP330 bootloader:**
   On OCTEON I, Linux never reads PLL multiplier registers; `octeon_io_clock_rate` comes solely from `octeon_bootinfo->eclock_hz` (`arch/mips/cavium-octeon/setup.c:715,745`). If the vendor U-Boot on WNDAP330 misreports `eclock_hz` by a factor of 2 (e.g., 150 MHz instead of 300 MHz—easy to happen with a 25 MHz vs. 50 MHz reference clock), `timeout_cnt` will be half of what it should be. Changing `divisor` to `0x80` in `octeon-wdt` would paper over a board bootloader bug while breaking CN30XX boards whose bootloaders report the true `eclock_hz`.
2. **Measurement ambiguity in `octeon-wdt`'s 3-stage countdown:**
   Measuring via userspace reboot timing can be skewed by the IRQ -> NMI -> soft-reset staging (`countdown_reset = periods > 2 ? periods - 2 : 0` at `octeon-wdt-main.c:447`, and `octeon_wdt.timeout = timeout_sec` at `octeon-wdt-main.c:557`), although those quirks tend to make timeouts *longer*, not shorter.

---

## 4. Recommended Follow-Up Checks to Ask the Submitter

A few straightforward checks on the WNDAP330 can settle this conclusively:

1. **Verify `eclock_hz` matches reality on the board:**
   - Check what clock rate the kernel logs at boot (`octeon_bootinfo->eclock_hz` / CPU clock).
   - Time `sleep 60` against a wall clock. `OCTEON_CVMCOUNT` (`arch/mips/cavium-octeon/csrc-octeon.c:138-142`) uses `octeon_get_clock_rate()` directly, and the UART FDT `clock-frequency` (`arch/mips/cavium-octeon/octeon-platform.c:911`) uses `octeon_get_io_clock_rate()`. If `sleep 60` takes 30 s or 120 s wall-clock time, `eclock_hz` from U-Boot is wrong.
2. **Measure the raw hardware period directly via `/proc/interrupts`:**
   - With `divisor = 0x100` (unpatched) and `/dev/watchdog` closed, `octeon_wdt` logs `Initial granularity 5 Sec` and pokes the watchdog on every period IRQ. Comparing `grep octeon_wdt /proc/interrupts` 60 wall-clock seconds apart isolates the hardware prescaler from userspace/countdown logic:
     - **24 interrupts/min (every 2.5 s)** while `sleep 60` takes 60 s -> confirms a real CN3010/CN30XX hardware prescaler of `0x80` (128), justifying the patch (with this measurement documented in the commit message).
     - **12 interrupts/min (every 5.0 s)** -> confirms `0x100` is right and the discrepancy came from elsewhere.
3. **Clarify scope in the commit message:**
   - If confirmed as a real hardware difference, state whether it is backed by the CN30XX HRM or empirical measurement on CN3010, and note that `OCTEON_CN30XX` matches CN3010/CN3005 (not CN3020).
