Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236563;
	b=MV6tEONHN+IbuHFiH4CZUs7qkibrCfMYsGZVBUeTnwlOLus414sUUEtyaFuDU3XCyKRJ
	 0ZueMal4u2ELIbIlmhFsh95jPJ1ENqEcRgNfV9FIiJ/gXTBbyhSzW7/4rHRpEoYMJQ8qX
	 AJNfu22bAJvgti04Vvx0mVmyDHtomhgxF4XrWNpLFZ6vZnBOymRLNzwSn2aF2/BkYKu5I
	 6TOdOD/y7MoIr5/61lXg/37DsUiPkcqdhdD4IjOMl2hI+5t9BznYSwTSdGmABYfJ79Pan
	 CJZ3Cl+Kmmvj+5Mb48a2oda1jxIIzJJmMJptpElUe/MwEYZmp5RW6QB0CAtRNryVgUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236563;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h3T/AIAA4n4VAlA4jcGeHs4PUoCt6kSelnwcY0vasVU=;
	b=0cpSzNsYrlguFy4DBRzZnKtm1DjYzE78c6/LSsZvC3pB0yfpJ5IZ1YonaTCw5s16r/qH
	 mJHONZj+xFXuSwBMBWVK8w5m9igero4zk5A075Dgyj6QHeQO2HxJZS6gZvf8s/J9DpiPX
	 aS+2/k+cYoy4mR0NsIrd7uy2I+rQJLE9J5uSwatwo0SojRcC0+DqX0XJBBqdfSAiqUhK/
	 RdnjSFkT/To2SnrwZcdWX+MhC+TmZRLP903cJ0/CfABW8MhO2nwDkOqDwQjJH3iIfHAp8
	 WayQ/P6sSdKIHQ9n4MZJwv5LggIvWhFt8MWgpPgLxzIenf0C4PvF8LkTWL4EClgpSXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=rQ6NVOmz;
	arc=none smtp.remote-ip=115.124.28.149
Received: from out28-149.mail.aliyun.com (out28-149.mail.aliyun.com [115.124.28.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98468606A6AB;
	Mon, 14 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98468606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=rQ6NVOmz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236559; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=h3T/AIAA4n4VAlA4jcGeHs4PUoCt6kSelnwcY0vasVU=;
	b=rQ6NVOmzQ+4Ttc4j7d1c89MRp8ro7dwIm5rbFeR5u7gOXM0gzc7f9J/A8W2/rD3n70tEeqc7BS1HamfI/CnUTvIYE/JGPAMA221Ax9l49wAOKk64FFTICnLgdKNEdqmnIKCuAEOwwEJNTMQQGAp1RE0DZLzogLRfQM6PgGKDqtU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.5490294|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.210009-0.0035221-0.786469;FP=2693115795589031911|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNNQi.b_1797236558;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNNQi.b_1797236558 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:38 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Jim Cromie <jim.cromie@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] watchdog: scx200: bound the margin to what the counter can hold
Date: Mon, 14 Dec 2026 16:22:38 +0800
Message-ID: <20261214082238.52859-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101659.1859966-1-zhugl3@xiaopeng.com>
References: <20261211101659.1859966-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Following your policy for drivers that do not use the watchdog
subsystem, as stated in the reply to the pika patch of the same
series, I am withdrawing this patch as well.  The problem it
addresses was not observed with real hardware.
