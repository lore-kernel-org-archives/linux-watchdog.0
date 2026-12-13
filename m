Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128181;
	b=BGXVxLBFieCnw5GLOoL6AcYbYR91patgv3uqKUNvkXW3Lwa4LV+92UdmvzLkdFW4jKEG
	 P/D8mY3adqiVRNoR8AlAqbBMIXBLBG6iyc+HAUNudm+IXWskzy/qyEKEgKbOu2X5XBkN9
	 GFcO8ZAvy8IpexCDviDuXgnKH6/r9o3YkTmYo6dG7qKSyjbLUazZnWKfKrNQb9buPYY/j
	 +jffHiIHRcR1yEX6H3TjXLy8J8jLD1hM51MCamvVv0xLZtkRoC8nFDkOGlZuBcI64nNad
	 09DoEirD9dZk6erl+Ose4WhIh8Du1PVwk6v/onF7es1d/vkULVWN/pgMGhb6SgWuo9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128181;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=/w0j4KTuCggm2UC0faSKKIvLP+tQDFOQlSeVDc2yG48=;
	b=SmOGr/wSCpc3nwWimY1jWNKV5t5BWeI4FJLq5UCmqO/iP0/y2CtrrHzLEih7bZK5ssr3
	 KCJiiLKWz3yq6qUsbcdyGeYd29VU3gXuW8HX6obdLZyjF/CpJ/yeFEAhfnrzcrvRZjYnn
	 szyfejGPz0vIuD/Gl1kPO1z7+4i3kb9GgXf8YPCwBHllccFXBp3S8WuZGmY+xDTj8W55Y
	 1kqIPR792Qqdjlj1cPTTYPnlB26rsaSy4wHWogc6bE0cwZPWBcEJtpPre1wb/h58ZblvI
	 Va0A0gV6YT8FckZiNYbCPyhAEYj1O097OHdnSnXtbd2e6Fc539v5PC30OoJEky6isQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NCLNPSiF;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FE0606A31A
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 02:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88FE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NCLNPSiF
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id c6mjxZBMVV16IcZ8OxW6nq; Sun, 13 Dec 2026 02:16:20 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cZ8Nx4GjlI1BWcZ8NxdL7n; Sun, 13 Dec 2026 02:16:20 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1dfff4
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=3OfnbWqpRXkE7MXKp-4A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=/w0j4KTuCggm2UC0faSKKIvLP+tQDFOQlSeVDc2yG48=; b=NCLNPSiFTT0KSsVTbFFxLGIw9T
	Tu0aP48EcSspcyCSuKO8yFZqWmMBXKj8o2Uux5VT2Gk/jeMATeHH3M+ZAb3RDTk+9vrwfDgxB/l+5
	We11pGhN6AkqGCZ507xeBE0n6u+hNaDO40F6cC9JwBdNX/WxEdZHXp4mB7CCxMN4FZT3OKuE1I/rc
	zTPb1dn0qh6Dh8K8iOvuyWLx+HVmR0LKJmH3jtNXdmxJDXBlU9SKe18Q1zB1/m/U+yb0uU/PoP9Zr
	Dbh80qB+3lTr56nlZ9jXzv/cBg/Ow8FqN451dxm4bT2Wd2VYPPQrlzYhAjjp062f92Z19ewvofd7F
	cBN9R97Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40708 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcZ8N-000000013fV-1V1O;
	Sun, 13 Dec 2026 07:46:19 +0530
Date: Sat, 12 Dec 2026 18:16:18 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v6 6/6] watchdog: booke_wdt: drop stale header line, load
 message and alias
Message-ID: <54b41fbb-6e65-44a4-9fcc-3e6e438bccf6@roeck-us.net>
References: <20261212233710.415874-1-rosenp@gmail.com>
 <20261212233710.415874-7-rosenp@gmail.com>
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
In-Reply-To: <20261212233710.415874-7-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcZ8N-000000013fV-1V1O
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:40708
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 32
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKq5a61CIQQEgBcrnmYEB7w9vPRFbmgkWyoZA2ksoHuc474TMtcmQ8+tLQfg5H1quZB1IWf6tAvOkq4zhBybpFceUelVfUGlmAgLZ3WTq5OK0qldJlJQ
 BhGuwLZOIRlPw6mzGw+vo/J8C/Vl1pqaj5PDxZqxdQSLuxRqlsxTmq7WDjc9oq0lxhYf8YhBc72jFrt2z3z8JuXUIJutAc9jP5JhB3P4w+RwYtjLcxLXPLen

On Sat, Dec 12, 2026 at 03:37:10PM -0800, Rosen Penev wrote:
> The maintainer named at the top of the file has not maintained the
> driver for years, the "driver loaded" message says nothing the driver
> being registered does not, and the MODULE_ALIAS() only repeats the
> module name.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
