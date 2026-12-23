Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036633;
	b=iLCDSDn9agxxoAeTmryUZyqcYy1u/r/AbYZeg0VTTNS3X6JytjtPsgL4y6jhsIS2t1Ti
	 7t9als2b48q2mj8Z73XhatFLN9nBTce7/9mwF6KYSG01gQ2G3/P/U7m9V8QMLIROBhcFG
	 I3hA/TowV/gb32LN0wnBkXoiblaDv0ILQkqnStIv/3Nt47Nl9uSUQOFT0V7ETE8lwlR4U
	 LXp8I6rOE0mTHEXbplCaWHHdOeDln+JJxJVI+2y0Tq6vuAmMEWKQbw5Dx6D5Vom0OC/FV
	 v4qUlc0WuHrA0qsZ0fcNtvPxNo+n8U8gVWZMtYX1kUcvEVuBg5587eeFMLNH47Bg7eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036633;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=03Keob0Hmy3vfC1R1du2KFswltSvTODw5iuKOB2Ktpg=;
	b=VV/ulg20sZeGQpHnvEmyghShjVKBjiM31GPX3hZfKUk8ZD9LiDZCTt93fY/rz8Sg+N9i
	 2xhmHW5nRbqBtGrJ2LOzMhaY11K6pETJr1fDylALkjnjVohtHVuCwru07Ut2I3QvhIP9m
	 z6G3X+rPdDH6Lrn4tD/COKZMdHGqqVyBe/gtt192bkNgueAp6YmKS5aH1U5QEOJrdzSqW
	 i4uawseMlVFaz9JCM39l+yl2S3HRltfS7SpblbBoNb4C5Ul2MiD69HODI+Z9UW3c712ty
	 D5GEHdjs029feb8xxCMGzcIBfOoUUEMepgTTu8L2NQfbvCyb9NyRDCXpm73QdfPD9LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=dLSOw6C+;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B16606A31F;
	Wed, 23 Dec 2026 14:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=dLSOw6C+
Received: from omf19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BDC8312073B;
	Wed, 23 Dec 2026 14:37:04 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf19.hostedemail.com (Postfix) with ESMTPA id 8ECF620025;
	Wed, 23 Dec 2026 14:37:02 +0000 (UTC)
Date: Wed, 23 Dec 2026 09:36:56 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Pavel V. Panteleev" <panteleev_p@mcst.ru>
Cc: joel@joelfernandes.org, paulmck@kernel.org, rcu@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Stable RT List <stable-rt@vger.kernel.org>,
 linux-rt-users <linux-rt-users@vger.kernel.org>, Clark Williams
 <williams@redhat.com>, Daniel Wagner <wagi@monom.org>
Subject: Re: [REGRESSION] RCU deferred-QS soft-lockup on PREEMPT_RT !SMP
 without self-IPI after b41642c87716
Message-ID: <20261223093656.72b3b854@gandalf.local.home>
In-Reply-To: <40451148-fee7-4c12-bb2c-98fb3396da16@mcst.ru>
References: <95d282e2-3711-4e46-acbf-f6ca68d79b9d@mcst.ru>
	<40451148-fee7-4c12-bb2c-98fb3396da16@mcst.ru>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 8ECF620025
X-Stat-Signature: 9n56cu76ct3y61gdquzs36wdqadxjzqo
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18gsWZGngySzGPWh4CRlDVUKcLXxIbeMt8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=03Keob0Hmy3vfC1R1du2KFswltSvTODw5iuKOB2Ktpg=; b=dLSOw6C+6AI8SR1tmgmO8ixaakUQvn1cua27Eqi6Rx2Cugo/cQa3GOg/kSRGRntp6v58ss/OSc4lqnB8MMVhFSOllPOq++6p3ogdG61rKOoiq+sxcwJbGIng7yOF/tGwMnQdydixQvUs88o5uScetB8Cqaw8CvW8Glcr90DZ1mc=
X-HE-Tag: 1798036622-796091
X-HE-Meta: U2FsdGVkX182rdKWZr6kiVH3TUawLvEla5w1czuWzGgNqPNDpPfLUP2zgnjJ4Ceydp7kB9UgKOixCDF8kuP5k/SaPjY7RkV/nJay/ZDOFSvPiwMPiILnTN5C6ypAT/yPeuNa5mWkKgqsH6G3Xz30GFMmqfDplI2BQt8KXu63jxi2ptgPKLticIlef6IXRFlsya+P0un9QnTyDEsrHt9aVciB+MppsI3E00ZKDOVrVay6c492MKDu4Y+2dPVNBDgqKgSTUbA4s+Lb9ei0ISt5eBGXY0/ZnpNB8w2P0lPApcuNpqHTEIRMRtpELvuSId3snEDce+eMkFsfcC/59F65f2GL8c26/f2nfQSWabvMjbu5lvB938Jj/EOl7qKaRKX1

On Wed, 23 Dec 2026 17:28:09 +0300
"Pavel V. Panteleev" <panteleev_p@mcst.ru> wrote:

> Hi Joel, Paul, and RCU maintainers, A correction to my earlier report: I=
=20
> initially missed that the regression is already addressed by 61399e0c54=20
> ("rcu: Fix racy re-initialization of irq_work causing hangs"). The=20
> soft-lockup on PREEMPT_RT !SMP without self-IPI after b41642c87716 is=20
> caused by racy re-initialization of defer_qs_iw: the work is=20
> re-initialized while already queued, and in hardirq context this leads=20
> to the work being queued on itself and the requeue loop never=20
> terminating. 61399e0c54 initializes defer_qs_iw once at CPU setup=20
> instead of on every queue attempt, which breaks that loop while keeping=20
> the HARD work and conditional defer_qs_pending handling from=20
> b41642c87716. So no revert of b41642c87716 is needed; 61399e0c54 is the=20
> appropriate fix for this issue. Sorry for the noise and for not spotting=
=20
> this earlier. One request: since b41642c87716 has already been synced=20
> into the RT tree (v6.1.190-rt70 -> v6.1.193-rt73 via f32fde594b), it=20
> would be good to have 61399e0c54 backported to stable-rt as well, so=20
> that the RT 6.1 users hit by this soft-lockup get the fix through the=20
> regular stable-rt updates. Would that be acceptable, or is there a=20
> preferred way to route the backport (e.g. via the RT maintainers directly=
)?

Yes, the RT stable maintainers will need to backport this. Looks like the
fix was added in 6.17, which means 6.12 needs it. That may need to be
backported to the main stable tree as RT was added to that kernel and that
affects mainline as well as the older RT stable releases.

It then should be applied to 6.6 and 6.1 RT stable trees.

-- Steve


>=20
>=20
> On 2026-12-23 15:48, Pavel V. Panteleev wrote:
> > Dear Joel, Paul, and RCU maintainers,
> >
> > We are seeing a soft-lockup on PREEMPT_RT 6.1-rt after b41642c87716
> > ("rcu: Fix rcu_read_unlock() deadloop due to IRQ work"), which came into
> > v6.1.193-rt73 via sync commit f32fde594b.
> >
> > Affected configuration:
> > - CONFIG_PREEMPT_RT=3Dy
> > - CONFIG_SMP=3Dn
> > - arch_irq_work_has_interrupt() =3D=3D false (no self-IPI)
> > - CONFIG_RCU_STRICT_GRACE_PERIOD=3Dn
> > - an expedited grace period is active
> > - the interrupted task is in an RCU read-side section
> >
> > Mechanism:
> > b41642c87716 makes defer_qs_iw always IRQ_WORK_INIT_HARD and changes
> > rcu_preempt_deferred_qs_handler() to clear defer_qs_pending only when
> > rcu_preempt_depth() > 0.
> >
> > Without self-IPI, HARD work on raised_list is run from the timer tick in
> > hardirq via irq_work_tick() -> irq_work_run_list(raised_list). Then
> > irq_work_single() calls rcuwait_wake_up() because
> > !arch_irq_work_has_interrupt(). rcuwait_wake_up() takes
> > rcu_read_lock()/rcu_read_unlock(). The unlock reaches
> > rcu_read_unlock_special() in hardirq, sees irqs_were_disabled,
> > exp_deferred_qs, and IDLE (just set by the handler), and re-queues
> > defer_qs_iw. Since the work is HARD, it goes back to raised_list; the
> > next tick repeats the same path. The expedited GP cannot complete, so
> > exp_deferred_qs stays set and the loop never stops.
> >
> > Abbreviated stack:
> > timer_interrupt
> > =C2=A0 -> update_process_times()
> > =C2=A0 -> irq_work_tick()
> > =C2=A0 -> irq_work_run_list(raised_list)
> > =C2=A0 -> irq_work_single(defer_qs_iw)
> > =C2=A0=C2=A0=C2=A0=C2=A0 -> rcu_preempt_deferred_qs_handler()=C2=A0=C2=
=A0 // sets IDLE if depth > 0
> > =C2=A0=C2=A0=C2=A0=C2=A0 -> rcuwait_wake_up()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -> rcu_read_lock()/rcu_read_=
unlock()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -> rcu_read_unlock_special()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -> irq_wor=
k_queue_on(defer_qs_iw) // requeue
> >
> > Before b41642c87716, defer_qs_iw was non-HARD and ran via lazy_list /
> > irq_workd in preemptible context with IRQs enabled, so
> > irqs_were_disabled was false and the requeue branch was unreachable.
> > The handler also cleared pending unconditionally. No loop occurred.
> >
> > A partial revert of only the HARD change is not sufficient: in irq_workd
> > rcu_preempt_depth() =3D=3D 0, so the conditional handler leaves
> > defer_qs_pending stuck in PENDING and causes an RCU stall. A full revert
> > of b41642c87716, or an equivalent fix, is needed.
> >
> > Could you please advise and queue a full revert for stable/RT?
> >
> > Thanks,
> > Pavel V. Panteleev
> > =20
>=20
>=20

