Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119089;
	b=AcFi4BE/SUTi4r46e+Mi33yuqrti3PBPpQEXo27ed1ES9Dmp3dCrCPb4XLya9GlZJ5Tt
	 STlZRRJrtsCoFPyxez8pAFmGsBSzsYwHLcF/azSC2INbRTsK/wup/SzFs0gaQOAORndS9
	 CPRpkMBDj/qmi1Ptr52boyUFhMNepUx5JFyGxEdnPnYngaLFRF7n7LijWc2IbGcO+1VeW
	 AYXAfTXPWTT6gNNaliz3GDVDuoDflIPw5PtNu+eoEvQiGwNYynME6hS+7mawawSxbp6hm
	 hREIy22RLhK+Eyj3ih4aFyQOlU0mmAtTRxo1S8l39Ofeu4Mqmdp5PeBFSV5Vz2KKsWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119089;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C3W3TZ6Y5YhqsnzA4cInbYaF/qztgW1CZMkA2MSk20E=;
	b=i8kzaRXHmz6u6TeyMyRV2avCsNdBrsS/3BYgjGaLq4qAnrhscqQVFDoBMr/3HO6kAP1W
	 sUmViIpnydqELZP+aEMeaHHKuAytLzOCdbYFe3044p80HfyS3WpwEcbfr3pZtV8ZgTBfr
	 T1p1I0TOSgktU/5WRmaIVeZ+3G6MpvnucBX+dwQxALEUwK4Fpe7zI8wmEYrbntCJ5Fg3Y
	 QpnSSV8hruFn6Y6FgLDLuzZA2n0OqweIDy2+RF96rvGj5nf2YntSqIDaG1vUAIIiQCmGG
	 9AbdEFyKCfn2uiaZcFmLxoxUvHIRVg3HBoaOh6go7DxEEl0gr3hLJgOFFv1lUEGn4vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIMSa4wm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D5B606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 23:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIMSa4wm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AE011F00936;
	Sat, 12 Dec 2026 23:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797119089;
	bh=C3W3TZ6Y5YhqsnzA4cInbYaF/qztgW1CZMkA2MSk20E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GIMSa4wm4t4wXz3BxGa4/9Bs35c4JCZ/Vz/c66BpMzbh8qjxeunQYUprLWhxGyIYf
	 B9E+2ZtETNCyn9ghOev4jiEbAWuXMFMcbCgyJoPygEhn4Gc602SplWjSXmZ51Lf1Bt
	 G2spfyZVTRHOP/jJwRg0/0uVKhOkpEU+DSLs7RzO+EtSquDgej8XBMwxkeEo2uv/LT
	 Kz9T+a9lOkOn56hvh+L1dAwom0r/eL7PAsFwHh1Q8ES00tGf7YMZ4ZY75dmRf69cS8
	 bB8vJb40IZ2L203tV0uzcQaGmPWwRy8qG059AdG3PDp99LPFYALuKAz6R6JYJ9Jqu+
	 3ghms86/VpVhQ==
Message-ID: <sashiko-outbox-266124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/6] watchdog: booke_wdt: report resets forced by the
 watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212233710.415874-3-rosenp@gmail.com>
References: <20261212233710.415874-1-rosenp@gmail.com>
 <20261212233710.415874-3-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 23:44:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] watchdog: booke_wdt: booke_wdt_init() misses offline or onlining
  CPUs
--

commit 95c8a9fad048f86efb31cf57de5effc56507b9e8
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: report resets forced by the watchdog

This commit reads and clears TSR[WRS] across all CPUs during
booke_wdt_init() on non-Book3E-64 systems so the driver can report
watchdog-induced resets via WDIOF_CARDRESET.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 993e811ff9d25..e9f049b2a883d 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c

[ ... ]

> @@ -246,6 +261,20 @@ static int __init booke_wdt_init(void)
> =20
>  	pr_info("powerpc book-e watchdog driver loaded\n");
>  	booke_wdt_info.firmware_version =3D cur_cpu_spec->pvr_value;
> +
> +	/*
> +	 * 64-bit Book3E clears TSR, and with it TSR[WRS], early during boot.
> +	 * TSR is per CPU, so check all of them.
> +	 */
> +	if (!IS_ENABLED(CONFIG_PPC_BOOK3E_64)) {
> +		bool reset =3D false;
> +
> +		booke_wdt_info.options |=3D WDIOF_CARDRESET;
> +		on_each_cpu(__booke_wdt_clear_reset, &reset, 1);
> +		if (reset)
> +			booke_wdt_dev.bootstatus =3D WDIOF_CARDRESET;
> +	}

[Severity: Low]
Can on_each_cpu() here miss CPUs that are offline or coming online
concurrently?

on_each_cpu() targets only currently online CPUs and does not serialize
against CPU hotplug, so a secondary CPU offline at boot (for example with
maxcpus=3D1) is skipped.  In arch/powerpc/kernel/time.c,
start_cpu_decrementer() leaves TSR[WRS] untouched on secondary bringup.

If only that skipped CPU recorded the watchdog reset, bootstatus misses
WDIOF_CARDRESET on this boot.  Because TSR[WRS] persists across normal
reboots, leaving it uncleared can also report a stale WDIOF_CARDRESET
after a later clean reboot once that CPU comes online.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212233710.4158=
74-1-rosenp@gmail.com?part=3D2
