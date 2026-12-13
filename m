Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128045;
	b=LILD92oEYKCwuZHTyo4Y7q7C24RQGy1+5UEhhH2R27yAbYOAfBJV2DPUuFT+2zWOSu9H
	 a1ZFi9tOlCMvhOftpJ9fDKs7y3+B/c/43DeT1GLBbax/u8mdbBC9Ge3K5iQHJAoVm2k2o
	 e7rOI9wVctiWlaNECOESQy65oj0mXbr7RQJYEfvrAC74IQFDW5eRqP3ZZQ+W4+y+9+32J
	 iPd4a+v37cfc8vxq0rHKzUO8CKr0sX4+IQTWMN492QMZfTVKISNAge48THNTBpoXHvlwX
	 BamnbLHAMS5kViYexnnlcJm4cQwF80yTXNHnOodRw82IElForXjwdOAuK54whBsWlCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128045;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=HshCGL+Bsk4TS4K7elLYB9K2UX9xor0OjkMDp/qAVzY=;
	b=J7oUh8nGKD+Vf0Zs3Sslja/N9tIFf9SwwSVmlReoy2+pKny+DLKiCdvpIElrYXCyHV/x
	 JxkyLezrAmb18YyRVIHBWTlL+n3vn4f2L3Mr0eTIzWPZR8efU/TKx3r1WdW0dQyqAtXWq
	 5AzJMLGQ54C5bNm1Jw+OOx0nc7BPqy27TFLknH9n5w8N5nfmHHi3KRkzAn28YN/JhbVMJ
	 LtoqUkXwQxfSPrprxO3xavATRlvTfovcGJWdKI0dzTZWARLeHAWJM129WGbFEw1d+qoCh
	 Khtun+5J63a2oJc/GVewmwsFPYJMHYvk7KKlVJctFbutb0BXoYDs2zl0Hi26A8feQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=h8DLrWIb;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8041606A31A
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 02:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8041606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=h8DLrWIb
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id cMl6xdR1E4vCDcZ6BxrWfy; Sun, 13 Dec 2026 02:14:04 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cZ6Bx0CtFuGcDcZ6BxvrH9; Sun, 13 Dec 2026 02:14:03 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b1dff6b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=4eVFOAsBk3LgZpWXgYEA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=HshCGL+Bsk4TS4K7elLYB9K2UX9xor0OjkMDp/qAVzY=; b=h8DLrWIbbQHgr9/zT4dwo9yLN8
	URKF+5KJ4bNdJU34XbbPZS++VfZ1eITW3be/Z2vE3cdnWRFuU23XP3vDfTqsDnACs9NfV+NfOdcmG
	72wUTJRgcsn+qtuOzljICPuyIWcCkGUHykN4fnltLmpGFOUwT+PVbZCwZ/zK4P93MgEL1wsvy2kvI
	YF2B6G5oPcI/CtSneOs9CqDo9t5fhjdStpwju/Lfy4ruvwrmUeYXSLl0bcD6RMhULaiAs0SNKOdx8
	b7sCentqfSVTshm4r6svmKg5bFCx3FbaFIjzUSTzaAN2WeU231vVYV6u+TsZWx2VMORboeYuEHk+4
	uOnRbgvw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:46258 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcZ6A-000000012k5-3d1w;
	Sun, 13 Dec 2026 07:44:02 +0530
Date: Sat, 12 Dec 2026 18:14:02 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v6 2/6] watchdog: booke_wdt: report resets forced by the
 watchdog
Message-ID: <56064649-1a6e-48ec-869f-11224b01b38d@roeck-us.net>
References: <20261212233710.415874-1-rosenp@gmail.com>
 <20261212233710.415874-3-rosenp@gmail.com>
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
In-Reply-To: <20261212233710.415874-3-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcZ6A-000000012k5-3d1w
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:46258
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 14
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMSXdOHH43Pddu3f6XBozNrYgRWWaFwjlzJEsGtWHvPU6FE7CrY7rOWc37v5AWP22HkasCPb9SYrRVNPMZbaUNz4bf7LM0sJvN4D01D9RhSrL/tj+BqR
 jn+lwVKCvFGOHL4dtLExIX39wGjcDwocCL/LcEiMeP4O1lPdzMHvVKZIejC5PDEAoPZlZe4CZfuhKIPyXBNPTWZiMZW5S86Tg+5sZjp5VPFzyQI+BZcyT8H4

On Sat, Dec 12, 2026 at 03:37:06PM -0800, Rosen Penev wrote:
> TSR[WRS] records the type of reset the watchdog forced, but the driver
> does not report it, so userspace cannot tell a watchdog reset from a
> normal reboot. procd for example logs "Watchdog does not have CARDRESET
> support".
> 
> The field is only cleared by software. A normal reset through DBCR0
> leaves it alone, so on a Meraki MX60 (APM82181) TSR[WRS] still reported
> a watchdog reset after two clean reboots.
> 
> Set WDIOF_CARDRESET in bootstatus when TSR[WRS] is set, and clear it.
> TSR is per CPU, so check and clear it on every CPU. 64-bit Book3E clears
> TSR in init_thread_book3e() before the driver can read it, so do not
> claim WDIOF_CARDRESET there.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
