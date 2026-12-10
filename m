Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884783;
	b=KSuRiPFh74IK6elo/SeZtPpMQc3U7pZ4yICnEKtw2lt255+BkTXqAZGQq7y5/XPoGauf
	 PCpM4HE+Yl/bzM2AKXZJKQ+mbO5aGU/4Jrrk4O0cgli6WJHBTCWD0jkt2WGrRpHzZPlE1
	 QcHL3eW0ltS6ig1ZB7GXv5SqwIH0ZAUO/yBq464hDBEthX4mtSsMhH0oYbFV1zUso/yid
	 9kKTxyLjCPoNbLdTouTV5bSBgyxK2Ad+8LEaf9BrWMT8CQReNOk4yeAVsxLP/pDPhCjvg
	 4U9iQ1Ud6DcYz/JjhkWay0NHrEz3xh+s3JL/FyZytmfvdB52ZtOQC/d1bjvtmE0bQHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884783;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=GERPWVqKvPVDE3X0SAWgz1utfemhTTze+rVUsAJXQIk=;
	b=xDB5JaNLS+JnImeoJkYLkjuJLrnIepOlgMtW0o2owCMPH/kwLj7yNQABNa2aZVnW9Nl5
	 71ydNv1Uc2/iNYmPhQJRfH0V7qd05myeiqcJQOaNcGD03IqSEUGaZ4KE4w0spNbrkdIn1
	 7n2OE4YDA8ZmATRdUi9FnC0jo7elL4PugY1UaUZLWlgeKvMc/riZxDMJKqtuIBcbFjHiV
	 rhBi9+7tPFJcTn3exhCbhOYnEm4ftsWOgXnqMLdG1r5KPB4dQZCzLyssCy7EbZ8S7cBR1
	 I+Q3TBqGCa5fi0AcBeLH0GhADyPKaY7v0Eq9auwISq0veoP96SPi9sB3HjXjlXJhCqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=F7wiKyn1;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF81606A335
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 06:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF81606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=F7wiKyn1
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id bLxXxbUy9yb4YbXocxB4M1; Thu, 10 Dec 2026 06:39:42 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bXobxuidAl0cZbXobxyEhm; Thu, 10 Dec 2026 06:39:41 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1a492e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=4vwk-bZWTQVbL87I-k0A:9 a=CjuIK1q_8ugA:10 a=O8hF6Hzn-FEA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=GERPWVqKvPVDE3X0SAWgz1utfemhTTze+rVUsAJXQIk=; b=F7wiKyn1YdCyiHitCBFuJNPCw1
	uE/R3TK3DIwxuxaeGfrESwjOtEchGQiyY8W7n9HHGiee3dOYT6m8+FkOtasRC5GxdHUvguzlIC9Jz
	rX1pGSOZtGefHH9iXhj1NJiE7/eqIyNxhdTQJiUmX7TPfVoGaKQULCfCxOHsIPlkUc+XwZDRFrTZI
	FibhiY5axjYh/iEa4DtH0wp5WX2EAsTBLwrJ/o4eymG2cUwU6cTgwzVf4sHiukvUrlbXmwM3yZUtD
	c79PumrnwjK1eidse5aus8/B6Q2AiiCyIYKqPMqoPpD/e7qT8oOFEGls9IDjTJa0BQQRFzsvX5vHf
	ihctyx5A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:52704 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbXob-00000002nIH-0rV2;
	Thu, 10 Dec 2026 12:09:41 +0530
Date: Wed, 9 Dec 2026 22:39:40 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v4 2/2] watchdog: ath79_wdt: convert to the watchdog core
Message-ID: <6c7aa76b-2fbd-4d7a-a6fc-48b81032a6b2@roeck-us.net>
References: <20261210061818.306060-1-rosenp@gmail.com>
 <20261210061818.306060-3-rosenp@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210061818.306060-3-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbXob-00000002nIH-0rV2
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:52704
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIEFa60oqAHeXY9AkKYWFSNHBN3z2b90pHWYUhX4t1gYU64qkrvoRRNEB7HRMr0mOJoqfnksRZgwYUGJkwolaBwK0Tx8oZ5xpItWQoqfQeSDSOTsaDx/
 aoQ7uWsyp9MhtWCZL/BidCOYmzGvyHa4S0i3DHLcPGeBTQCJd8AhgrPdEfRtUbRU8rbZ84tzcK6q67R8ccAGMFbVQIdowUcNtV6wXlUtTxEqnZLsC4llzC8y

On Wed, Dec 09, 2026 at 10:18:18PM -0800, Rosen Penev wrote:
> The driver open-codes the /dev/watchdog interface with a miscdevice and
> keeps its state in globals. Convert it to the watchdog core:
> 
> - keep the registers, clock rate and watchdog_device in a per-device
>   struct instead of globals. This also fixes a bug: after a failed probe
>   or an unbind, the global register pointer was left set, so every later
>   probe, such as a retry after -EPROBE_DEFER from the clock, failed
>   with -EBUSY;
> - let the core handle open/release, magic close, nowayout and the
>   ioctls;
> - report the hardware limit as max_hw_heartbeat_ms rather than capping
>   the timeout to it, so that longer timeouts are handled by the core's
>   pinging. The TIMER register counts down at the watchdog clock rate,
>   so it covers only U32_MAX / rate seconds: about 107 s from the 40 MHz
>   reference clock on QCA955x, about 21 s from a 200 MHz AHB clock on
>   AR913x;
> - take the timeout from the "timeout-sec" DT property or the module
>   parameter through watchdog_init_timeout(), falling back to 15 s as
>   before;
> - replace the .shutdown hook with watchdog_stop_on_reboot();
> - if the bootloader left the watchdog running with the full chip reset
>   action, mark it WDOG_HW_RUNNING so that the core keeps it alive until
>   userspace takes over. The timer is not touched in probe: the core
>   pings it on registration when handle_boot_enabled is set and leaves
>   the bootloader's countdown alone otherwise.
> 
> Tested on a TP-Link Archer C7 v2 (QCA9558) running linux-next with the
> driver as a module:
> - ping then magic close stops it; close without magic resets the board
>   after the 15 s timeout, and the next boot reports WDIOF_CARDRESET;
> - a 150 s timeout, beyond the 107 s hardware limit, resets the board
>   150 s after the last ping;
> - a watchdog started from the bootloader with a 107 s timer is kept
>   alive by the core past 107 s until userspace opens it; with
>   watchdog.handle_boot_enabled=0 the board resets when the bootloader's
>   107 s countdown expires, not 15 s after the driver loads;
> - WDIOC_SETTIMEOUT to 30 s and no more pings resets the board 30 s after
>   the last ping;
> - rmmod and insmod work, and with nowayout=1 timeout=20 a magic close
>   does not stop it and the board resets 20 s later.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied, and thanks a lot for doing this!

Guenter
