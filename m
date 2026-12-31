Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729162;
	b=h55PW4OH3x4NxxB2FbidZv0Lr8XQDgB5YMsrcpv/grjNGHNffrMEgMuWApMtq/CajEHY
	 mgW5Toc3sS/KsdfW0cpLySW0HJ5tmvFfTw2rfthycQGLcTIG9svrCPapoBNQX8TxWH8iD
	 f7Zs/rbzVbM6I8xX7OqqfQ/OKyWS9dN4hN7VpUjKSSzP7HOoicUXkoLLYZVlVfeRkRdzS
	 uzSQEruHzS8EI5J8b7d2Xw7tW6ZsuYJRPhoz8pUOGVnU2vVNCurWm/wXskXJ5yzLD+dyA
	 u6th8lM0QQHpao4pCF6/3X6MhLdtWuulM+qGdb5A9sHQauxJBulpgqYmsuPi8ClWlIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729162;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=w2v0MDgq4No8dsIUZNIepU72K6+KdKZRff9DEFp1lNI=;
	b=kNGysLGjcQ50JFfeujuSnYdOrfdTObNlY33U6lNHcGUf7JlrWiIYgl3Bwda4MMLms/bY
	 tkM3lHl2OFEzieK10mQmedE2WkVMU8IoqyWXylj/r3r3odmdtKQD4fCaTznBoGFArFDcW
	 r8xz2EqZ2Fr5KqsPsnW1WnjCeWKzW3P8umEYTcOyPklTRtG5nz6i7cwaeDviCOx4pRuio
	 F89R4aVvrVoTtdiXzgWI4X2l5dO3md8M3cwf1Pr5fx4IAgDQ2ev6bC6Ly5YL0KyY4ozRR
	 2n/k+kLzlv8ujrDseYbH2PUFfG3XMUh+DTFfyoZ8Usy0bjuAZtt9q6+AhDjxhQtZxVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z8eiZmc4;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BAD606A683
	for <linux-watchdog@vger.kernel.org>; Thu, 31 Dec 2026 14:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BAD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z8eiZmc4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798729160; x=1830265160;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bZrFhteVtuEbH5dTzm5JztCbujXvJ7qb/FLEBqsoFiM=;
  b=Z8eiZmc47u967t/XRoYxMnbLEablM/+ipd1J8J4SxAYx4zBZuGfosPBa
   HnDfF9cTauiYsm/da0aQynvITzx5SW1Zxiw/w0iPx+qdySy3pt9LRzATB
   l9DDDUb70kaLCTcV+hSvgA7O7bHp2vt3z3RwMgLqalT6XFTtwyhtUyMvW
   xWKlpUFidJFoir89RV6nJ1yhxoGh8f2LB3loePf54rS5haPGhBn8oa2OT
   d7QOxzM0y10v5bP7L5luMXEgIvWvye6j4EdQuKM/9kwmpesScXHZu1uPT
   T0RsHqcHnPL8Gg9fAgppcqql+thHvuvyMpisXFoBKemhVru62RjKsBlJV
   g==;
X-CSE-ConnectionGUID: TTXzeuPrTNCtmzZxKIhaWw==
X-CSE-MsgGUID: LwKJUxo9Sd6uWJvl1Tf37w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2382239"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="2382239"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:59:19 -0800
X-CSE-ConnectionGUID: cY4Ri3EjS1WsVeCHe9Y8/A==
X-CSE-MsgGUID: 1KLe09YfSg6qGtTDn/DYTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="18732094"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 31 Dec 2026 06:59:13 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjHcV-000000000UB-0DIz;
	Thu, 31 Dec 2026 14:59:11 +0000
Date: Thu, 31 Dec 2026 15:59:09 +0100
From: kernel test robot <lkp@intel.com>
To: Hongyu Xie <xiehongyu1@kylinos.cn>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>, Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Tejun Heo <tj@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev
Subject: Re: [PATCH v5 2/7] arm64: paravirt: implement
 kvm_check_and_clear_guest_paused() via PV_TIME_ST
Message-ID: <20261231155006.QnW7BTvK-lkp@intel.com>
References: <20261231073111.22366-3-xiehongyu1@kylinos.cn>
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
In-Reply-To: <20261231073111.22366-3-xiehongyu1@kylinos.cn>

Hi Hongyu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7]

url:    https://github.com/intel-lab-lkp/linux/commits/Hongyu-Xie/watchdog-add-touch-budget-limit-to-detect-touch_nmi_watchdog-livelocks/20261231-153105
base:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
patch link:    https://lore.kernel.org/r/20261231073111.22366-3-xiehongyu1%40kylinos.cn
patch subject: [PATCH v5 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
config: arm64-defconfig (https://download.01.org/0day-ci/archive/20261231/20261231155006.QnW7BTvK-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231155006.QnW7BTvK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231155006.QnW7BTvK-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/kernel/paravirt.c:481:23: warning: 'arm64_pv_steal_check_pause' defined but not used [-Wunused-function]
     481 | VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
         |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/arm64_pv_steal_check_pause +481 arch/arm64/kernel/paravirt.c

   480	
 > 481	VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
   482							 u64 *last_steal,
   483							 u64 *last_mono,
   484							 u64 *accum_ns,
   485							 bool *inited, u64 thresh_ns)
   486	{
   487		return __arm64_pv_steal_eval_pause(now_steal, now_mono, last_steal,
   488						   last_mono, accum_ns, inited,
   489						   thresh_ns, NULL);
   490	}
   491	EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_check_pause);
   492	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
