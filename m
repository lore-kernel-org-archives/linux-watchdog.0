Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128154;
	b=kkr3CO0cv61Xvv7W4y9xirHz+QhOvqR29LQNNgbN3Wl3d3OovWHHvFJ5q/teekGdWP8I
	 MnvJVH/Ru0GxzdSwVTGstwMy0nY8+gT/tsaysFCroK2YVn9ZoNQfSWlvdYqwqzpAQlhWn
	 j2URud4pjYKdhFlNSmm1iygdcBo4DirV+xDBOXKW0xZjtdh0P5xz9mGAGTZWun2WT68yT
	 yypbO+NDtpVQn962ddGUXLgxw5CBtAeFSRM8a4RqAh/yKG11lyfyJDmUhFjJ8YzDIsbR0
	 VT6NqhCyeNd+YrvEcceAeUBSTRrKF/TyV/NdXzMZYJ0F+hi4OP4Z5crsj4qANwWu/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128154;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=4LirLo30nx4JNDeqVdxVbppDKV6CV4PxBVDnZl8IaXA=;
	b=0KKeHXxSIMEpDXV0tSw4wIhQiepbrv6KJCwaNLgzLiMAGgiMId+o0BdQrgFvs68X2V6M
	 ZX8Mw1U2gILNk7OasAjU+UudYmavQRSZAtKh4+ZofJPcnIhMoKjntYRmXIFvutiC19uuV
	 pAmP12MCMjwvEBxKaX5YV3r5YvDOlpM9ZBlDgp2lppVk0J3EH+Yfbz4FdJ32s2LWdV/GS
	 J3vw2Mas7yNbdvoNaxPNHon0UqlTgqUlus1RrUqNFsXkQ8YMhWTy0WoWXH3Mxs6Zmkfjb
	 meGHG4CKuG+r5RimWzFdcAoR0zY1IiDcVQB/z0mSoINBZ7dL49Qz5BajMoAoKZAns5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ijmcLwyD;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F1F606A31A
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 02:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ijmcLwyD
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id c6mhxZBKkV16IcZ7wxW6k1; Sun, 13 Dec 2026 02:15:53 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cZ7wxQMHbdTimcZ7wx8a8m; Sun, 13 Dec 2026 02:15:52 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1dffd8
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=mn4bSTUPa6_ojMEqV5cA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=4LirLo30nx4JNDeqVdxVbppDKV6CV4PxBVDnZl8IaXA=; b=ijmcLwyDOwdWOFRYrXCsyhGL7l
	xTBzeJ4YV8JzbBMqg+GAYxRL7PHSbZu3dEweUbcnwRdhy6tBu0+GsTNchrcpwoUzM+xwZDO8EPsT+
	ktfHaT8uKdjmrXBUf3dL3r0K8+1UHt7GKJNk41RhMig+2wFcYqNzWGuFfeDTDMRIUmNeO0SNnEpKZ
	jPz3mqYuJueJYTskevDbBqfQ65L6IvDV1KKb6NYOcC9pxQJlelYMGSCYw6qUxGccdwZHfnKu2IiB0
	4/153GlmlqgF7pc+/5xL6W7HuJUBxwQKDGibX0Tyy5pLo4nuaVzy5/dgjLNrgzMr8EhZO1he31GBH
	GW98J0dQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51474 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcZ7w-000000013TL-01Ev;
	Sun, 13 Dec 2026 07:45:52 +0530
Date: Sat, 12 Dec 2026 18:15:51 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v6 5/6] watchdog: booke_wdt: tell the watchdog core about
 a running watchdog
Message-ID: <1994f3b9-9c33-42e2-92bb-c40efc9714f0@roeck-us.net>
References: <20261212233710.415874-1-rosenp@gmail.com>
 <20261212233710.415874-6-rosenp@gmail.com>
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
In-Reply-To: <20261212233710.415874-6-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcZ7w-000000013TL-01Ev
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51474
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 26
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFBfZ3AM1u6ssaYFbdePYICGGT4p/qmx0W3vj4PrORQJ4yPDsRFAxuR+NaaZDLdKo9hYQReDMErYWUkX/pp8prDFol15iD0bVbKpGV5Bw7FfSXUXYhxr
 aN8hk/e/OTKxBNeOQTsGM10WOFvo4MaYNRBpnNYmXCrrmBhIFzbn16IaUJ98kSJFVpSoU9+MUpPk5CFYcv+QlcmlbAxKk7mlQf1rduvsiKOQQIxTfdGexiDf

On Sat, Dec 12, 2026 at 03:37:09PM -0800, Rosen Penev wrote:
> With booke_wdt_enabled=1 the driver starts the watchdog at boot, and a
> bootloader or a previous kernel (kexec) can leave it running, but the
> driver does not set WDOG_HW_RUNNING. The watchdog core then does not
> ping it until userspace opens the device, and the board resets if that
> takes longer than the timeout.
> 
> TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the
> watchdog was started. On e500 the stop sequence leaves it set with
> period 0, and early boot clears TCR[WPEXT], leaving periods 1 to 3. They
> all practically never expire, and the driver never sets them, so on
> e500 the watchdog only counts as running with a nonzero TCR[WPEXT]. TCR
> is per CPU, and a bootloader may only start the watchdog on one of them,
> so check all CPUs.
> 
> If the watchdog runs, start it again, so that every CPU gets the period,
> TCR[WIE] and a reset type, and set WDOG_HW_RUNNING, so the core pings it
> until it is opened. Opening the device then only pings it. Do not
> change a reset type that is already set, and give the CPUs without one
> the reset type found on another CPU, so that all CPUs reset the same
> way. Only write the period in set_timeout() while the watchdog runs, as
> on e500 that would start a stopped watchdog again, for example when the
> driver is reloaded.
> 
> If the device then fails to register, stop the watchdog again where it
> can be stopped, as nothing would ping it.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
