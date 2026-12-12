Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041973;
	b=uArox0xju6cPJt5fW8xbaiY57lwN5NeNckYtKt6G2VWot75GtK8VaviFhzIRjYZ0i/zT
	 lG8sMw1cAu5rofuFBt+5lirt9kBsrBS7YPt/0aqnl59+2V0bzOJ/M4ToyyaQK/lgzVRCe
	 FHk2zc9R0hgsRYfDLl41NuPXupQh0fDsjxy8sO1q5ngastGdsOROUM+xc+RyVseCmp9k+
	 fnHgTUxpnr5CVZ/JiHXBRgtZ1htTTeeLQJ2mwYWLGwA0mlIbvLYL740YDjL0jMReZ7POo
	 9Jt2L2VCLy6OVyoqrWuymrDN1bC/IQV40I0L8FP5GfmYYQmMz567WGa4TZ0k9FeBWsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J5d2+StsW67KSUGMuMuGX/B6gA8g7KUAOtmciqIykWo=;
	b=dTF3+AazAMPeBJodd0lYaPFq1IkKmeRGwaYjglaWIqaVYK1Aa9RUVMoUioRwo3ZPOHhh
	 c5Sqon3Fj4AC3M+sLpREVuFjwQudnHIQv2WTd904POsi+XNrh0PVGwdbJIKA6yifypx7B
	 jX8GZlgMPYiasbGw4f7NVuoNs3idR+G3ziX1OSgazZvjCFe2KFSqnlzcA/e1JszDd38nF
	 /FN7K+Blg3Kij+qqreJg3v/gYv2mdve9uN6il6GRt06OfanHhLO08Z/vdPm4koczfz5bO
	 qV/RRaUtGJZSQPKJOcvDUbriBV3/rgguUoS3AQdyLArN8HtdYu/fJ2TqBGCI4Bf4bTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvxaxbD8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CEC606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 02:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvxaxbD8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3CAE1F00936;
	Sat, 12 Dec 2026 02:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797041972;
	bh=J5d2+StsW67KSUGMuMuGX/B6gA8g7KUAOtmciqIykWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZvxaxbD8XP1Wv9/ti9DumAGLsawPeikP3PYwnTzQ0WAlJ8Qxj9t9dPYC7JWp+xlzW
	 iJfuw/BYtug2RG32ba8z26NGSmA3t9+uVrmrHdj2P54QgCtDEb9pKYvZsepceK7q6v
	 3K6WqWUbH7o+8yga94xEAQ+bePxL6QgVOC4MArGAx2ezdTvx/JEY3Dua+8W23+xAJE
	 jAVgyQYWMOvlDPiEDKutYla6lAz+bT7rrzzjgR7vsu6cNs5KI8v9TcaJzgwATaYBd5
	 fL69AwpqDEA4blqccDcgjO9IKHOFKs9vyqLs6x5Wr7RFQBrBFkf3Kz9xfV/A664mrp
	 dqVw1cztMpNNg==
Message-ID: <sashiko-outbox-264886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/5] watchdog: booke_wdt: report resets forced by the
 watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212020652.777628-3-rosenp@gmail.com>
References: <20261212020652.777628-1-rosenp@gmail.com>
 <20261212020652.777628-3-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 02:19:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] watchdog: booke_wdt: booke_wdt_init() reads/clears TSR[WRS]
  on one CPU only
- [Medium] watchdog: booke_wdt: init_thread_book3e clears TSR[WRS] on
  64-bit Book3E
--

commit 55b24201396c8fff647324b007869e749b277cc7
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: report resets forced by the watchdog

This commit advertises WDIOF_CARDRESET in booke_wdt_info and checks and
clears TSR[WRS] during booke_wdt_init() to populate bootstatus.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index b3e889b6c9590..020f72b1d548c 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c
> @@ -208,7 +208,7 @@ static int booke_wdt_set_timeout(struct watchdog_devi=
ce *wdt_dev,
>  }
> =20
>  static struct watchdog_info booke_wdt_info __ro_after_init =3D {
> -	.options =3D WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING,
> +	.options =3D WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING | WDIOF_CARDRESET,
>  	.identity =3D "PowerPC Book-E Watchdog",
>  };

[Severity: Medium]
Can WDIOF_CARDRESET work on CONFIG_PPC_BOOK3E_64 platforms?

During early 64-bit Book3E boot, start_initialization_book3e() (and the
secondary CPU init paths) call init_thread_book3e(), which writes back all
set bits in SPRN_TSR:

arch/powerpc/kernel/exceptions-64e.S:init_thread_book3e() {
	...
	mfspr	r3,SPRN_TSR
	mtspr	SPRN_TSR,r3
	...
}

Because SPRN_TSR is write-1-to-clear, this clears TSR[WRS] before
booke_wdt_init() runs, so userspace is told WDIOF_CARDRESET is supported
while bootstatus always reads 0.  Preserving TSR[WRS] in
init_thread_book3e() by clearing only TSR_ENW | TSR_WIS | TSR_DIS | TSR_FIS
(as start_cpu_decrementer() does) would keep the reset status intact.

> @@ -237,6 +237,17 @@ static int __init booke_wdt_init(void)
> =20
>  	pr_info("powerpc book-e watchdog driver loaded\n");
>  	booke_wdt_info.firmware_version =3D cur_cpu_spec->pvr_value;
> +
> +	/*
> +	 * TSR[WRS] reports a reset forced by the watchdog. It is only cleared
> +	 * by software, so clear it to not report the same reset again after
> +	 * the next reboot.
> +	 */
> +	if (mfspr(SPRN_TSR) & TSR_WRS(3)) {
> +		booke_wdt_dev.bootstatus =3D WDIOF_CARDRESET;
> +		mtspr(SPRN_TSR, TSR_WRS(3));
> +	}

[Severity: Medium]
Does reading and clearing SPRN_TSR only on the current CPU miss watchdog
resets on SMP systems?

SPRN_TSR is per-CPU and booke_wdt_start() arms the watchdog on every online
CPU via on_each_cpu(), so a reset triggered by another CPU will not be seen
by booke_wdt_init() and WDIOF_CARDRESET will not be reported.

Clearing TSR[WRS] on only one CPU also leaves stale bits on the other CPUs,
which can falsely report WDIOF_CARDRESET after a later clean reboot.

Because booke_wdt_init() runs in preemptible context, migration between
mfspr(SPRN_TSR) and mtspr(SPRN_TSR, TSR_WRS(3)) can also clear TSR[WRS] on
the destination CPU while leaving it set on the original CPU.

Checking and clearing TSR_WRS(3) on all online CPUs via a synchronous
on_each_cpu() callback before watchdog_register_device() would avoid these
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212020652.7776=
28-1-rosenp@gmail.com?part=3D2
