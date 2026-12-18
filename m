Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628291;
	b=hvLEm9NygIDVhMgrP04l8G8M0B1dTLb6Qyn5WJK6iI471dfcCduAIv9dndk1uBjQ51h3
	 dmyTG99W8MxICSGuW39y6N3ZkLAfhtOhDbeLJlgp0cygIKCLZmR/sjMsDH/4b8hYZnmCi
	 +25zDN8BWTpvnO0gz0sadfS02B51CZaU71Cgsn03wDmZgTfKaaSs39fZtsOoGgVRt/f0l
	 YivBRwxvMOfON80vflGJqWtDeGYihKDbKYVHVR57Mihhn3PvjHFgYjZiTfsRaWv62RUVj
	 4qh3vKdMMumIRhj/YXlKTSgqMwDur9MvkAWpU9HKh4sr+rJ0XCw1KxQp2GWqekknGnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fvGCv7vDgPSWj6YxWZ9htAwLlXtlHkI+1ADDXNWv2rA=;
	b=H9xjLEcnngv+BQ0TGMovDpNXovsAYj7M5UP6EHvPR2nRkEVeM29nXfNl6AbCgEgxSIFJ
	 zQeCnd8oe7WQP81phTVcpPiASNiil/je9KwSoYuZ6gqW+sVthMt7ydaFBd80Ul7VtUT/X
	 GuGaDwW9txyVww1V+TqxLH8oaTADEGKip3z73FsxO5v6wJDfaVypSruGm3G5VUJSn8sD7
	 p/u3MJ0ejVGTo1kJ+aNNxKse6Fdcgko0Xy9WKHlbDXGxbhxJPQLAJjJexQrjjXb2AyoT6
	 02Kt6upqFaPJC/8O3DdeM4jqBG5H+9OiUj8PB/b2eVDaGZquChqUfR4B4ZF2a3MQlsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU5Swapa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFD1606A333
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 21:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU5Swapa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FD2E1F000DA;
	Fri, 18 Dec 2026 21:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797628290;
	bh=fvGCv7vDgPSWj6YxWZ9htAwLlXtlHkI+1ADDXNWv2rA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nU5SwapaJpG3LlmsRyMMmJflH8VOw27J/417zN0115WLnrBiEY4fRMzgVG/LIeD3q
	 pY/d9FvbT8V0AuM8qyO8rfSqNwh8FlPwjMGDsf/jOqQ98+DibO7hlp4dgfgF4+I//v
	 PHa+XB3QzeErXOjT93KnpusrnPOjG1BRr24XGKG3m4Vk8r8UHWRdfUA72el5XpcO+y
	 uYVdvWvk0/Md8YLrbUfw8jlbE+YymLCFYfi/A+y7mGVAZk9zsqq8WP6+o5ZJX6WKS1
	 qv+H/wETpdQLgDTr4FXzrCQ2TuBWSeFpDCA84uXNruNC6na/QK6Y5PLTyW4GfX/7TN
	 D6CBITPsVrBrQ==
Message-ID: <sashiko-outbox-278678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] watchdog: sbsa_gwdt: Stop the keepalive worker
 during system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Cemin" <dcemin@nvidia.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261218205806.1983388-3-dcemin@nvidia.com>
References: <20261218205806.1983388-1-dcemin@nvidia.com>
 <20261218205806.1983388-3-dcemin@nvidia.com>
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
Date: Fri, 18 Dec 2026 21:11:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] watchdog: sbsa_gwdt: watchdog unrefreshed across hibernation
  sync and writeout
- [Medium] watchdog: sbsa_gwdt: pre-suspend ping skipped under MediaTek
  WS0 workaround
- [Medium] watchdog: sbsa_gwdt: stale last_hw_keepalive in
  sbsa_gwdt_resume()
--

commit de36c473ca89e5d0fd12e8cf635b5d99e54d9144
Author: David Cemin <dcemin@nvidia.com>

watchdog: sbsa_gwdt: Stop the keepalive worker during system sleep

This commit calls watchdog_stop_ping_on_suspend() in sbsa_gwdt_probe() so
the watchdog core stops its keepalive worker across system sleep instead of
leaving its timer armed while the hardware is stopped.

> diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
> index 10aaec2b9f40e..30291c6a6f578 100644
> --- a/drivers/watchdog/sbsa_gwdt.c
> +++ b/drivers/watchdog/sbsa_gwdt.c
> @@ -426,6 +426,13 @@ static int sbsa_gwdt_probe(struct platform_device *p=
dev)
>  	}
> =20
>  	watchdog_stop_on_reboot(wdd);
> +	/*
> +	 * The hardware is stopped across system sleep, see sbsa_gwdt_suspend().
> +	 * Stop the keepalive worker of the core as well: it has nothing to
> +	 * refresh, and its timer can end the sleep on systems where a pending
> +	 * timer is a wake source.
> +	 */
> +	watchdog_stop_ping_on_suspend(wdd);

[Severity: High]
Can stopping the keepalive worker here leave the hardware watchdog
unrefreshed during hibernation and trigger a spurious panic or reset?

watchdog_pm_notifier() stops the worker on PM_HIBERNATION_PREPARE and keeps
_WDOG_SUSPENDED set until PM_POST_HIBERNATION.  Because sbsa_gwdt_pm_ops
uses SET_SYSTEM_SLEEP_PM_OPS(), dpm_resume(PMSG_THAW) calls
sbsa_gwdt_resume() and restarts the hardware right before swsusp_write()
writes the image to disk.  If writeout exceeds the timeout (10 s default),
the watchdog fires WS0 or WS1 while userspace is frozen and the worker is
stopped.

The same gap exists during pm_sleep_fs_sync() before freeze and during
swsusp_read() after PM_RESTORE_PREPARE when the watchdog is already running.
In normal suspend with timeout * 1000 > max_hw_heartbeat_ms, stopping the
worker at PM_SUSPEND_PREPARE also shrinks the window before
sbsa_gwdt_suspend() down to max_hw_heartbeat_ms.

[Severity: Medium]
Can watchdog_dev_suspend() skip the pre-suspend keepalive on MediaTek rev 0
in single-stage mode and allow a WS1 reset during suspend preparation?

When need_ws0_race_workaround is set, sbsa_gwdt_set_timeout() sets
min_hw_heartbeat_ms to timeout * 500 + 1000.  At PM_SUSPEND_PREPARE,
__watchdog_ping() normally sees ktime_after(earliest_keepalive, now), skips
the hardware ping, and defers it onto wd_data->timer.

watchdog_dev_suspend() then immediately cancels wd_data->timer, discarding
that ping.  Contrary to the commit message, no final keepalive is sent,
leaving as little as timeout / 2 - 1 s (0.5 s at min_timeout) before WS1
hard-resets the system if suspend preparation does not finish in time.

[Severity: Medium]
Does sbsa_gwdt_resume() need to update last_hw_keepalive now that
watchdog_dev_resume() runs on PM_POST_SUSPEND?

sbsa_gwdt_start() refreshes the hardware at resume time, so in single-stage
mode WS0 asserts timeout / 2 later, while last_hw_keepalive still holds the
pre-suspend timestamp (ktime_get() pauses across sleep).  When
PM_POST_SUSPEND calls watchdog_dev_resume() -> __watchdog_ping(),
earliest_keepalive is computed from that stale timestamp.

Under need_ws0_race_workaround (min_hw_heartbeat_ms =3D timeout / 2 + 1 s),
about 1 s of monotonic elapsed time between the last pre-suspend ping and
sbsa_gwdt_start() schedules the first post-resume ping right onto the WS0
edge, where the hardware can ignore it and later reset via WS1.

Calling watchdog_set_last_hw_keepalive(&gwdt->wdd, 0) after
sbsa_gwdt_start() in sbsa_gwdt_resume() would align last_hw_keepalive with
the restart.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218205806.1983=
388-1-dcemin@nvidia.com?part=3D2
