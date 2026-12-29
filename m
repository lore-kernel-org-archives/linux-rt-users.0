Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558141;
	b=Jhr7Y878r0UUKIsbcsUz8P0n+AfLohxREWZRb9XoKps22SwZSaATrb8mH8EIXePTKQ6q
	 2GXepxbFo2IsqYKl7pNbT0ovnqpSI/15PpTuhnE9iw7ggDqdfC8UUQM9OxCwoRNUdwQ6k
	 Y0+lpxTqgywKdj2VjgIvK+ufYI/cMs9u1JyV/pntD/Kqf+A/V6yvtyCGa/INUbJxWXXKq
	 PsvaomxlSGD1ktuIbo2xvAiyw4Lva1Eop5O3ISoR+eabE0vcdtvlkLGCYrhf1QZs8B8s+
	 NOKhd/dQXBYMVbt2JJgAAvjdJORCvmvubiAqxY0fryh9ErSFJIa+lOUHvWj0Ybuaimg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558141;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=AJ6bEOG+DmABIHALCAzUg9sFWAfX+oIhau1EZM6Uw7Y=;
	b=f4QS72KLaLBSXVrvEIWUTIkOoHgouXpSRtSoP4FY5UenAahR6z0SRpfFwvPxODJdHQUk
	 vNvXi1en5vpcMQoBiXZVBWRKSzHxNepmAXpmBSb1pSrLqbq9LblQBkRnVncfOKtiv6OwD
	 LYIihpFWTkAIbBzksdVzv/RvFZ6AIW8QeEnQD3qMbm7WyGpSwfGMyCf/9ZvOYX45dXy7t
	 OMklPvPhu2Gr0HCwgFmOsKdYdFg0LXYepbQFlkMk0Rvipd0ZCv0VVuIcr8wQYHTjIJVxN
	 hmt4PNSHJhLq1CHh0wCLKxKiIah76uxu8xX+Jpj9lwcaSrQ0PYhdKRZau4msPzWzghg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=5Myfmisi;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326D4606A335;
	Tue, 29 Dec 2026 15:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 326D4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=5Myfmisi
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 83CA01A0994;
	Tue, 29 Dec 2026 15:28:52 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id 4DDD96000B;
	Tue, 29 Dec 2026 15:28:50 +0000 (UTC)
Date: Tue, 29 Dec 2026 10:28:48 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Juri Lelli
 <juri.lelli@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Martin King <martin3kx@gmail.com>, Thorsten Leemhuis
 <regressions@leemhuis.info>, David Fisk <lord.xidious@gmail.com>,
 regressions@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-rt-users@vger.kernel.org
Subject: Re: [PATCH v2] sched/rt: push a queued task when its priority is
 boosted
Message-ID: <20261229102848.48af3810@gandalf.local.home>
In-Reply-To: <1798345728.74227.127490358758355@gmail.com>
References: <CAEB5A_91hob8ddOhW=PrO1=O7GrFmSxY3r1-_Ard6x8KHHuJGA@mail.gmail.com>
	<20260814183652.611e7ecf@gandalf.local.home>
	<6db9c47f-a1f8-49dd-9e80-f9014d75f9e8@leemhuis.info>
	<20260903092037.5b739980@gandalf.local.home>
	<20261015061915.126442-1-chaosheng.qu.linux@gmail.com>
	<20261015084615.05957ae3@gandalf.local.home>
	<179526068763.97100.12205093734161349836@gmail.com>
	<20261124120829.53F8ppqc@linutronix.de>
	<1795844918.22303.56574936672463@163.com>
	<CAJiLh+0QvskU67x2y8mpryq1XHg+f68o=ofynyX_0+bb=myA5w@mail.gmail.com>
	<1798345728.74227.127490358758355@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: bbxwdbczmcumei3o6nt9kzg4t7pnctpo
X-Rspamd-Server: rspamout08
X-Rspamd-Queue-Id: 4DDD96000B
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18tsSDj0ifbMw6cBIoI5R+wxN3qGtKqZEA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=AJ6bEOG+DmABIHALCAzUg9sFWAfX+oIhau1EZM6Uw7Y=; b=5MyfmisixKu99SFueFRXX4b/i/p6PsqKaUcsQX8e7UAIbNtgXqJwDqXep2wXrWVnzSD2b13zOK0DC0J0r3KK91sjpE2PMDt6mdidG9FFasSE+H/6WXKdMu40bMvVwK9iwHm3l+Ne74XRwREXE0JeLhwbr6FGWHi4JOL/KFbZR5E=
X-HE-Tag: 1798558130-635131
X-HE-Meta: U2FsdGVkX18lvzBD3vn4KuwB3ss4eIN2tRqIFcm3EVBum30ReQSy8rn9A9cskDc5uoUUNZm/g5HsbHtrnqSMloMPWp33BT9gi93GuOStndjIF2S0+fPr4kka0BKFMkGEIfTswBlR/0lxseB5d2wSh5TNPmWHNVIvPpuA3ykI8EsHev/bs6PTdm9zWWTz04GvmbMpPlACoHezeuwTt5jWD9iSFzFU57MFUh7Pu2FQo+SOUnaz/6IieCtcFgodEDk7+PHMOYA4gSjO1IJ6Zryf5pnnH+d+TgOc8Y+SK2vWL6VXnJEeYVsk77szydoLExO1fWBdDuH+8FZogtU2uOXTxwOKj8YiwG0dJnMwLl7jYvWF4gRPo07Ybcbboxkjh1McCAy4U10A5I2MTQhyc5XCpw==

On Sun, 27 Dec 2026 12:28:48 +0800
Chaosheng Qu <chaosheng.qu.linux@gmail.com> wrote:

> A PI boost can make a queued task the highest-priority RT task while it
> still cannot run on its own rq. prio_changed_rt() only calls resched_curr()
> in that case, so the task waits for the current task to schedule out.
> 
> The pull side may not rescue it: pull_rt_task() only picks a task whose
> affinity includes the pulling CPU. With RT_PUSH_IPI off, a task whose mask
> excludes the idle CPUs can wait behind the hog.
> 
> Queue a push when the priority of a queued, non-current RT task goes up.
> Refresh its pushable entry first, since it still carries the priority from
> enqueue time. push_rt_task() then decides whether a target exists.

As, so if a task just became RT the RT overload mask isn't updated so it
can be missed.

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve

