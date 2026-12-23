Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.19.1.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056767;
	b=vGL1tNgD6omLNtuCWMZlP0d5OKQ6f8ev+qZhQhCVupumi2SGbyRdnv+S695vptSIZygH
	 7CgiWr5ipWBNyEKh43NZvDNlmWvQXt3fnFzJuu8w+cbhNtDr/7IAY5ypMGTAS79J1zkiq
	 AkJ6vv8QHNcuC2+U036iLA4mT8M/j76MFKPF116UHxB+etKpL6hoTXz4NMh6mV1HWUWji
	 Q0QxrtFFP9LPbD+iv9bZuAqA+71a2R8mkC8FkLlbWq4voNRzX6JgTT/YWPY4AH20KkJwc
	 iQRQ8NTROIuLxp38WtEVIk8eHb0UO5ly7aq8CgV4B/ytYGQohug6U84ERW0i7fMGCsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056767;
	h=DMARC-Filter:Received:X-Spam-Status:X-Spam-Tests:Received:
	 Received-SPF:Message-ID:Date:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-PPP-Message-ID:X-PPP-Vhost:
	 X-Virus-Scanned:X-Virus-Status;
	bh=Ei2tcTyCQRasD/tWdM92ALpz79YLqh9rSyz8BN5YaKA=;
	b=2rNVFPfn5ib5a40gZXS/274meZmH857rE9myEuAnXifQ8Q7+o0xTKLj8SRgt7LwNLD+Y
	 xBqrQtRcXj2+DLJylY2brQMty4uDLfecJry47/16yO9ECBJSftOW1VmOnDGbRTgsfY9C6
	 BUlWyr+abfOGDZG/eJ5ccUCHHjVOzRCg5TG4iH+LaHJkuSRTQI3F5vHRZ4Hr5IqlSP23H
	 o4MWZLF9l9KURUvKYFDraYDNtube2Q8nfix0P2ZGqe51IiMzAoyJ1MT6dA/eGroa4HZRa
	 5W1Ya8TwWWmJWk8QL9GP1DyJkcn/5v8gM1ZhSavlj0dOV/AxUV0KbAzpxsQ0eXtaZxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=11110b.de;
	spf=pass smtp.mailfrom=11110b.de;
	arc=none smtp.remote-ip=84.19.1.230
Received: from sm-r-011-dus.org-dns.com (sm-r-011-dus.org-dns.com [84.19.1.230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91BB606A31A
	for <linux-rt-users@vger.kernel.org>; Wed, 23 Dec 2026 20:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B91BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=11110b.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=11110b.de
Received: from smarthost-dus.org-dns.com (localhost [127.0.0.1])
	by smarthost-dus.org-dns.com (Postfix) with ESMTP id BC931A4A36
	for <linux-rt-users@vger.kernel.org>; Wed, 23 Dec 2026 21:12:38 +0100 (CET)
X-Spam-Tests: AWL=-0.900,BAYES_50=0.8,DMARC_NONE=0.1,HEXHASH_WORD=1,
	RCVD_IN_HOSTKARMA_BL=1.5,SPF_HELO_PASS=-0.001
Received: from ha01s029.org-dns.com (ha01s029.org-dns.com [62.108.32.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(No client certificate requested)
	by smarthost-dus.org-dns.com (Postfix) with ESMTPS id 20E5CA4A32;
	Wed, 23 Dec 2026 21:12:38 +0100 (CET)
Authentication-Results: ha01s029.org-dns.com;
        spf=pass (sender IP is 92.206.49.73) smtp.mailfrom=s@11110b.de smtp.helo=[10.0.0.30]
Received-SPF: pass (ha01s029.org-dns.com: connection is authenticated)
Message-ID: <b2df3351-244a-4878-bfdc-ae1a1c1add8f@11110b.de>
Date: Wed, 23 Dec 2026 21:12:13 +0100
Content-Language: de-DE
To: stable@vger.kernel.org, rcu@vger.kernel.org,
 linux-rt-users@vger.kernel.org
Cc: regressions@lists.linux.dev, Joel Fernandes <joelagnelf@nvidia.com>,
 Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Boqun Feng <boqun.feng@gmail.com>,
 Sasha Levin <sashal@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: =?UTF-8?Q?Sebastian_Drey=C3=9Fig?= <s@11110b.de>
Subject: [REGRESSION] 6.1.191-rt71: boot hang on uniprocessor PREEMPT_RT after
 "rcu: Fix rcu_read_unlock() deadloop due to IRQ work"
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179805675595.660667.12278791423296207217@ha01s029.org-dns.com>
X-PPP-Vhost: 11110b.de
X-Virus-Scanned: clamav-milter 1.4.6 at smarthost-dus
X-Virus-Status: Clean
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list

Hi,

Starting with 6.1.191-rt71, our uniprocessor PREEMPT_RT board (Microchip
SAMA5D4, Cortex-A5, single core) hangs early in every boot. 6.1.190-rt70
boots fine. The hang is still present in 6.1.195-rt75. 6.1.196 does not
change kernel/rcu.

Symptom
-------
The kernel stops at a random point between about 1.2 s and 2.8 s after
start (somewhere in the initcalls / early user space). There is no oops, no
panic and no RCU stall warning; the board is dead until power-cycled.
With "earlycon keep_bootcon initcall_debug ignore_loglevel" the boot
console and the ttyS0 console stop at exactly the same moment, so the
whole CPU seems to stop (we assume in interrupt context), not just the
printk threads.

Bisection
---------
All kernels below are 6.1.y with the matching -rt patch and the same
config. Within 6.1.190..6.1.191 we bisected by reverting parts of the
stable range from 6.1.191-rt71:

   6.1.190-rt70                         boots
   6.1.191-rt71, 6.1.193-rt73, 6.1.195-rt75     hang
   6.1.191-rt71, stable range cut back to just before
     6b552ffd21f9 ("rcu: Fix rcu_read_unlock() deadloop
     due to IRQ work", upstream b41642c87716) boots
   ... cut back to just after 6b552ffd21f9        hang
   6.1.191-rt71 with 6b552ffd21f9 and its follow-up
     d36d8a7cf0e1 ("rcu: Fix rcu_read_unlock() deadloop
     due to softirq", upstream d41e37f26b31) reverted        boots
   6.1.195-rt75 with both reverted          boots; 10 plain
                                     reboots and 5 full
                                     system reboots OK,
                                     the board's
                                     application runs

We reverted the follow-up only because it depends on 6b552ffd21f9. We did
not test reverting 6b552ffd21f9 on its own (on top of d36d8a7cf0e1).

We also ruled out the backlog NAPI threads that are new in rt71 (hang
with them disabled).

The same 6.1.195-rt75 kernel source (different config, CONFIG_SMP=y, four
cores, i.MX6) runs without problems on another board of ours.

What we think happens (unconfirmed)
-----------------------------------
Before the backport, rcu_read_unlock_special() on PREEMPT_RT (without
CONFIG_RCU_STRICT_GRACE_PERIOD) set up defer_qs_iw with init_irq_work(),
so the handler ran from the irq_work kthread. The 6.1 backport always uses
IRQ_WORK_INIT_HARD(), so on RT the handler now runs in hard interrupt
context. And when it interrupts an RCU read-side critical section
(rcu_preempt_depth() > 0) it sets defer_qs_iw_pending back to
DEFER_QS_IDLE, so the work gets queued again. On a single CPU we suspect
this turns into an endless queue/run cycle in interrupt context. We have
not confirmed this with a trace: the board has no JTAG, and the hang
stops all console output.

The commit message says "[neeraj: Apply Frederic's suggested fix for
PREEMPT_RT]". Is the 6.1 backport missing a prerequisite, or does it need
an RT-specific adjustment for 6.1? We are happy to test patches.

Not tested: a 6.1.191 kernel without PREEMPT_RT on this board, and
mainline or newer -rt series.

Config (relevant parts)
-----------------------
   ARM, sama5_defconfig based, Cortex-A5 single core
   # CONFIG_SMP is not set
   CONFIG_PREEMPT_RT=y
   CONFIG_PREEMPT_LAZY=y
   CONFIG_TREE_RCU=y
   CONFIG_PREEMPT_RCU=y
   CONFIG_RCU_BOOST=y
   # CONFIG_RCU_EXPERT is not set
   # CONFIG_RCU_STRICT_GRACE_PERIOD is not set
   CONFIG_IRQ_WORK=y
   CONFIG_HZ_PERIODIC=y
   CONFIG_HZ=1000
   CONFIG_CPU_IDLE=y (no SoC cpuidle driver)

Full config available on request.

#regzbot introduced: 6b552ffd21f9

Thanks,
Sebastian Dreyssig


