Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274792;
	b=OU0mOC8KSg8fkXAWU8yeHnrKhmY5e87jLcJJ8GzRgXz2ItbzRjSLBlKI/PFvmJIL0GF1
	 mnqMhv5309lRxpiEj7vEkjzzlSIT1fA3hqMqnN/OTORwLIaEqtsSJAdOaTGPK+we9gh7D
	 UL3LIPDjCKliEhdQvu6ByMRwBGFARaCkNiU7wj5FfPelm1Sf2LCgn1jOeJC3A59dJsb13
	 5/Zdjl/hsBySKz6m70se0Dx4pGolU1ZMwSC/RWgpGZ2NrXP2AhmIf43cIoLbxFU7ZzUai
	 b+XV0B0Xd3aQzxHJndyWeegY42aWGBslakfDlFJ1ABkYTko/1aehyPBCprYQvet7b5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274792;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=uQFw8uFf/jsrWXhyZmsdCv3ILSkgmtJgbBjYNJF6vuc=;
	b=PCOWnGkoxtJJ+/bK29vtZq7nsX/jTRER7IuvEdw32ALzqBz3D8II7jbLNJfrNL219XWl
	 5VOIKR04/F41SOyj4kg/KtQVND4c3k/gNsBSdptKodDcSejRgIs/SxW3r1AncTR6CBnd4
	 I5DPtN7EQEDg1fXdTbDc9nxUeuR+CzsZ1irNULR3wnUFoI4kyGJvQtPEPiRfa0559oIGC
	 rv74lx1m8WnJSqubUcttQWT/2lw1XDqqNeGafOxMaCXnJH6PMB448AsjsIo9RXKRdqukV
	 OamywUud/Bis4IZuwa5pC3gVuT74Cod7V1W/FqcEml0nPCocRpawi53asHfKGyNSdqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2kXTPElL;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0823606A31F
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 18:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0823606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2kXTPElL
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id d8XQxlwTiV16IdBH4xguvR; Mon, 14 Dec 2026 18:59:50 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dBH4xDRdKZHbudBH4xSk1r; Mon, 14 Dec 2026 18:59:50 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b203ca6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=xhYYFxbCAAAA:8
 a=09brT-drh8anoSg3FrgA:9 a=CjuIK1q_8ugA:10 a=Rg6463XBLwNuYgV4He63:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=uQFw8uFf/jsrWXhyZmsdCv3ILSkgmtJgbBjYNJF6vuc=; b=2kXTPElLa1S/s3Gc4WPG/2fDSw
	faHFAxGozPG8DYOgIydsBJ4qGsYGgjM1mpJ9QY+g7t1Njj68USMccmTXPaIFbA13/GpjlF8PTEzFG
	v1cPloVuCRjAEAgISFlEVQ1CYOa7f8uEWOSVWuy0CVEvS49eCkz2nkrz3yypTQ0yn4/ex4xA5E+J9
	VR7SQMFoHo1/Xi0+ZCIkrbfvrQ0v6tjTUBTYL8K/WTTnUs/fDAS7mjgLSAU88cmflV17ZhMadViNm
	vQW7ISnCFfsiy1Nl4Obs6SUTtEOYXL5kLa44GMpZ905Jy+TsYMk93cNxL35iyTaQ6n6c5kzi9NT/V
	bIX4iBkw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48286 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdBH3-00000003W2Z-3yKL;
	Tue, 15 Dec 2026 00:29:50 +0530
Date: Mon, 14 Dec 2026 10:59:49 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Kazuki Shimizu <kazubu@jtime.net>
Cc: Sander Vanheule <sander@svanheule.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] watchdog: realtek_otto: do not sleep in the restart
 handler
Message-ID: <e0875021-a03d-459a-8346-42ccac6bf317@roeck-us.net>
References: <20261214153511.874938-1-kazubu@jtime.net>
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
In-Reply-To: <20261214153511.874938-1-kazubu@jtime.net>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdBH3-00000003W2Z-3yKL
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:48286
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 44
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAGst42G5en009W1cFgkZq7RGACGdn7Gp40O6OmoKNOtbIHa+hL9F6iO2mu064QV+ZqCHLOV3qA5HSP6DMnVOLWvUg1z8CFT5dlxnNdMMm98caTcEjcT
 WoprCKRH4l1fPLbpPtv1W+enJzHKmKzqjxyaB+joUXbrN7tb/Au//jWAhn5WK8MaGqKq7YperYGC0BBXaZOAeUaTf5E2F06tYPyOf/aeNN214QEuk8/1P8Hc

On Tue, Dec 15, 2026 at 12:35:11AM +0900, Kazuki Shimizu wrote:
> The restart handler runs after the other CPUs were stopped, with
> preemption off. It calls disable_irq(), which may sleep.
> 
> Since commit fcc1d0dabdb6 ("genirq: Add interrupt redirection
> infrastructure"), synchronize_irq() calls irq_work_sync(). On an
> architecture with no interrupt for irq_work, such as MIPS, that
> function always calls synchronize_rcu(). The grace period cannot end
> when the RCU kthread last ran on a CPU that is now stopped. The task
> that restarts the system then sleeps for good, the watchdog is never
> set to reset the SoC, and the system stays up with one idle CPU:
> 
>   reboot: Restarting system
>   rcu: INFO: rcu_sched detected stalls on CPUs/tasks:
>   rcu: rcu_sched kthread starved for 6002 jiffies!
>   rcu: RCU GP kthread last ran on offline CPU 1.
> 
> Use disable_irq_nosync(). No other CPU can run the handler at this
> point, so there is nothing to wait for.
> 
> Fixes: 7d7267ae639d ("watchdog: Add Realtek Otto watchdog timer")
> Signed-off-by: Kazuki Shimizu <kazubu@jtime.net>

Applied.

Thanks,
Guenter
