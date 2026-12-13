Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127978;
	b=av5Nv6B88aQf0OUNfdnyEc8CbbvJIptmN0bGA4WmXwswkKrlQOgmW3jj2fZZtq/JFgFE
	 CI1ia5NqVU3e5G/ZNsfSGVspoU5YqQSjR7VCDXFSvcGf4FB5Ov+UDfMw5UOcsgXrNN4Oh
	 KAnDa92PYBPhthWeTIP/8qYSHVGEOhcKbycu+kkFdlIMe3NqL7/VCa7gqpup8mAlLXSew
	 cSP5QQHaJNMhAvYCw+IwA8XF41HnhAMs6Sly9uo27zy2J6NudqpkUweaDrpzoJVroiII7
	 YEsdxZHPMEEngHFYW3i/g155MfGL2T92sjdTFU2OY5KZlljqCX0beCr5wdct3J2Z9CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127978;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=Sjp7/pIViwFcuKYhPqgpawDZXi4wjya1ERiOxvfI6pc=;
	b=VnRtJId8Opqbm+TBFahFaNLlK6WxLlciIVbzRRZntpUkI8ZLyXNrl2Yiq2HFTdmp7flO
	 KYmYgUb6WGK3tNYyrgHNrfj1+mjFAE11u/YNx+lmVn5IFVHCUcAxy0MgDoMVwzZ2HJdfL
	 DIUKCzDMpchgyiTLPyk1i4C7egvCJ/wZm1FWzBMLKgHq4KUR9rfbdPR/Dx6t3tjTXSs99
	 pEmTUZmtg7RVfyRLnIN80Z4X2He0YR/g0QmDkrrR9nPSU7ZN085+SlppNzLjNaBwVW+CO
	 zZSIgNEgdHgf9yL+/mxRhYVIVFzvCDCRGUKiQ+m763jBBHjxYdooTDV2/N+5XuennfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Ev03+HrG;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D9A606A31A
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 02:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Ev03+HrG
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id cDLAxpQV3X1kwcZ57xRx1I; Sun, 13 Dec 2026 02:12:57 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cZ57xGSYj2M28cZ57x9n32; Sun, 13 Dec 2026 02:12:57 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1dff29
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=PofIh8hO01kFWyy-:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=pGLkceISAAAA:8 a=AWLCVGutd9bp__phyeEA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Sjp7/pIViwFcuKYhPqgpawDZXi4wjya1ERiOxvfI6pc=; b=Ev03+HrGm7raEN8pp9hpmcH0if
	ka9fgc4gtBpiB0Ncxl08nHU5YrPOI04dwHJ1gKSrsZa6DxNPg/zAIln3YURy9Hauam8Z+mnt4U1CZ
	DGyQ4zqAXRjsQbMi43sDgzP6slIVPQzKhmFoUgkh4/4G8jGXKBxkLcMzForLRvefID4TeLq2JeEJP
	liVpbhTFSM/Om0UCqFQJZ7VhQUIB++55icqA007g+T4xDl0pOe7OtQRuU39kzNU/RoiXynJXUXmgS
	8glkn1uOiIX8p92Sqx33AnFmzKdMKxP7cSOef2XHAyLG2LeZm51WXYUtpg5TZ5iXvqGufndpq5Y20
	ZkMqZU8A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51162 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcZ56-0000000120r-2r3K;
	Sun, 13 Dec 2026 07:42:56 +0530
Date: Sat, 12 Dec 2026 18:12:55 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v6 4/6] watchdog: booke_wdt: wait for the other CPUs to
 update the watchdog
Message-ID: <f0147220-aa40-42e2-86e4-a1fcda7b31b6@roeck-us.net>
References: <20261212233710.415874-1-rosenp@gmail.com>
 <20261212233710.415874-5-rosenp@gmail.com>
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
In-Reply-To: <20261212233710.415874-5-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcZ56-0000000120r-2r3K
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51162
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLB97CQcAB7sOD3MUq5kBj4DVDgBIDo2HNpVz6w9ra4mIVM9eJzYMbMM9FcPvXBnVFGlbc56Lj19KdoC43yLz53Zu9ioXg3FWWPsY0gGVhO5vlrgsiSk
 ncsj6LsOMWLwau1Q5bdr1Hf1c38lsmStk2vFtJdc7hjurV569KCd3d4UFkn15nUMVsU08FH9ObjESHV/Mb7ccW3xJ7M63esz3kSDYAZXEebJJbhyvDovIF2l

On Sat, Dec 12, 2026 at 03:37:08PM -0800, Rosen Penev wrote:
> The driver sets up, pings and stops the watchdog on all CPUs with
> on_each_cpu(), but does not wait for the other CPUs. When the module is
> unloaded, it can be freed while another CPU has yet to run the function
> that stops the watchdog there, and start, stop and timeout changes can
> return before every CPU has them.
> 
> All callers can sleep, so wait for all CPUs.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
